-- e-signature: PostgreSQL 16 reference schema.
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE teams (
  id    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name  text NOT NULL
);

CREATE TABLE users (
  id       uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id  uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  email    citext NOT NULL UNIQUE,
  name     text NOT NULL,
  role     text NOT NULL DEFAULT 'member' CHECK (role IN ('admin','member'))
);

CREATE TABLE documents (
  id                  uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id             uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  title               text NOT NULL,
  status              text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','sent','completed','declined','voided','expired')),
  original_file_key   text NOT NULL,
  original_sha256     char(64) NOT NULL,
  page_count          int NOT NULL CHECK (page_count > 0),
  page_sizes          jsonb NOT NULL,                       -- [{ "width": 595, "height": 842 }, …] in PDF points
  completed_file_key  text,
  final_sha256        char(64) UNIQUE,                      -- lookup for the public verification page
  audit_head_hash     char(64),
  message             text,
  expires_at          timestamptz,
  created_by          uuid REFERENCES users(id) ON DELETE SET NULL,
  created_at          timestamptz NOT NULL DEFAULT now(),
  sent_at             timestamptz,
  completed_at        timestamptz,
  CHECK ((status = 'completed') = (completed_at IS NOT NULL)),
  CHECK (status = 'draft' OR sent_at IS NOT NULL)
);
CREATE INDEX documents_team_idx ON documents (team_id, created_at DESC);

CREATE TABLE recipients (
  id              uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  document_id     uuid NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  name            text NOT NULL,
  email           citext NOT NULL,
  role            text NOT NULL CHECK (role IN ('signer','approver','viewer')),
  signing_order   int NOT NULL DEFAULT 1 CHECK (signing_order >= 1),
  status          text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','opened','signed','approved','declined')),
  token_hash      char(64) UNIQUE,                         -- set on send
  otp_required    boolean NOT NULL DEFAULT false,
  time_zone       text,
  opened_at       timestamptz,
  acted_at        timestamptz,
  decline_reason  text,
  UNIQUE (document_id, email),
  CHECK (status NOT IN ('signed','approved','declined') OR acted_at IS NOT NULL),
  CHECK (status <> 'signed' OR role = 'signer'),
  CHECK (status <> 'approved' OR role = 'approver')
);

CREATE TABLE fields (
  id            uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  document_id   uuid NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  recipient_id  uuid NOT NULL REFERENCES recipients(id) ON DELETE CASCADE,
  type          text NOT NULL CHECK (type IN ('signature','initials','date_signed','name','email','text','checkbox')),
  page          int NOT NULL CHECK (page >= 1),
  x             numeric(6,3) NOT NULL CHECK (x >= 0),
  y             numeric(6,3) NOT NULL CHECK (y >= 0),
  width         numeric(6,3) NOT NULL CHECK (width > 0),
  height        numeric(6,3) NOT NULL CHECK (height > 0),
  required      boolean NOT NULL DEFAULT true,
  value         text,
  filled_at     timestamptz,
  CHECK (x + width <= 100 AND y + height <= 100)
);
CREATE INDEX fields_recipient_idx ON fields (recipient_id);

-- Freeze: once a document is sent, recipients can't be added or removed, roles and order can't change,
-- and field positions can't move. Values (fields.value) and statuses still change while signing.
CREATE OR REPLACE FUNCTION document_is_draft(p_document uuid) RETURNS boolean AS $$
  SELECT status = 'draft' FROM documents WHERE id = p_document;
$$ LANGUAGE sql STABLE;

CREATE OR REPLACE FUNCTION freeze_sent_fields() RETURNS trigger AS $$
BEGIN
  IF document_is_draft(coalesce(NEW.document_id, OLD.document_id)) THEN RETURN coalesce(NEW, OLD); END IF;
  IF TG_OP <> 'UPDATE' THEN RAISE EXCEPTION 'fields cannot be added or removed after sending'; END IF;
  IF (NEW.page, NEW.x, NEW.y, NEW.width, NEW.height, NEW.type, NEW.recipient_id, NEW.required)
     IS DISTINCT FROM (OLD.page, OLD.x, OLD.y, OLD.width, OLD.height, OLD.type, OLD.recipient_id, OLD.required) THEN
    RAISE EXCEPTION 'field positions are frozen after sending';
  END IF;
  RETURN NEW;
END $$ LANGUAGE plpgsql;
CREATE TRIGGER fields_frozen BEFORE INSERT OR UPDATE OR DELETE ON fields FOR EACH ROW EXECUTE FUNCTION freeze_sent_fields();

CREATE OR REPLACE FUNCTION freeze_sent_recipients() RETURNS trigger AS $$
BEGIN
  IF document_is_draft(coalesce(NEW.document_id, OLD.document_id)) THEN RETURN coalesce(NEW, OLD); END IF;
  IF TG_OP <> 'UPDATE' THEN RAISE EXCEPTION 'recipients cannot be added or removed after sending'; END IF;
  IF (NEW.role, NEW.signing_order) IS DISTINCT FROM (OLD.role, OLD.signing_order) THEN
    RAISE EXCEPTION 'recipient roles and order are frozen after sending';
  END IF;
  RETURN NEW;
END $$ LANGUAGE plpgsql;
CREATE TRIGGER recipients_frozen BEFORE INSERT OR UPDATE OR DELETE ON recipients FOR EACH ROW EXECUTE FUNCTION freeze_sent_recipients();

CREATE OR REPLACE FUNCTION freeze_document_file() RETURNS trigger AS $$
BEGIN
  IF OLD.status <> 'draft' AND (NEW.original_file_key, NEW.original_sha256, NEW.page_count)
       IS DISTINCT FROM (OLD.original_file_key, OLD.original_sha256, OLD.page_count) THEN
    RAISE EXCEPTION 'the file of a sent document cannot change';
  END IF;
  IF OLD.status IN ('completed','declined','voided','expired') AND NEW.status <> OLD.status THEN
    RAISE EXCEPTION 'a finished document cannot change status';
  END IF;
  RETURN NEW;
END $$ LANGUAGE plpgsql;
CREATE TRIGGER documents_file_frozen BEFORE UPDATE ON documents FOR EACH ROW EXECUTE FUNCTION freeze_document_file();

CREATE TABLE audit_events (
  document_id    uuid NOT NULL REFERENCES documents(id) ON DELETE RESTRICT,
  sequence       int NOT NULL CHECK (sequence >= 1),
  type           text NOT NULL,
  actor          text NOT NULL,
  at             timestamptz NOT NULL DEFAULT now(),
  details        jsonb NOT NULL DEFAULT '{}',
  previous_hash  char(64) NOT NULL,
  hash           char(64) NOT NULL UNIQUE,
  PRIMARY KEY (document_id, sequence)
);

CREATE OR REPLACE FUNCTION forbid_audit_change() RETURNS trigger AS $$
BEGIN RAISE EXCEPTION 'audit events are append-only'; END $$ LANGUAGE plpgsql;
CREATE TRIGGER audit_events_append_only BEFORE UPDATE OR DELETE ON audit_events
  FOR EACH ROW EXECUTE FUNCTION forbid_audit_change();

CREATE TABLE signatures (
  id            uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  recipient_id  uuid NOT NULL REFERENCES recipients(id) ON DELETE CASCADE,
  kind          text NOT NULL CHECK (kind IN ('drawn','typed','uploaded')),
  image_key     text NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE templates (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id     uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  title       text NOT NULL,
  file_key    text NOT NULL,
  page_sizes  jsonb NOT NULL,
  roles       jsonb NOT NULL,      -- [{ "key": "employee", "label": "Employee", "role": "signer", "order": 1 }]
  fields      jsonb NOT NULL,      -- same shape as fields, with roleKey instead of recipient_id
  created_at  timestamptz NOT NULL DEFAULT now()
);
