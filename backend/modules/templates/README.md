# templates module

**Owns:** `templates`.

- **Use:** copy the file reference, create recipients from `roles` with the given names and emails, and the fields with the `roleKey` → recipient ids; then the normal send.
- **Bulk send:** a CSV with a column per role (`employee_name`, `employee_email`…) → one document per row (a job per row, a summary report).
