# Validation and runtime checklist

## Completed locally

- SQLcl 26.3.2 APEXlang validation of the full `apexlang/` tree.
- Static review of page names, references, parent/child bindings, report links, dashboard queries, and install dependency order.
- No APEXLang compile errors. The validator reports deprecation warnings for the APEX 26.2 `regionBody` page item slot; it remains the catalog's accepted item slot.

## Pending target connection and approval

- Inspect live table columns, identity settings, keys, constraints, triggers, indexes, and view status in `WKSP_SABO`.
- Confirm the Dashboard view columns and run the dashboard queries against live objects.
- Import the application into workspace SABO only after separate approval.
- Runtime test create/edit header, title/reference search, all child modal CRUD, CLOB code display, file size, authorized BLOB download/delete confirmation, and trigger-generated status history.
- Use a disposable test record only after approval and remove it only after separate cleanup approval.

No database DDL, APEX import, or live test record was executed in this session.
