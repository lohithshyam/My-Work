# Application architecture

## Runtime structure

The application is authored in APEXlang 26.2 and uses Universal Theme (theme 42). APEX Accounts authentication requires a signed-in user. An `Authenticated Tracker User` authorization scheme is attached to data-changing processes and authenticated pages. User text is escaped by report defaults; code/script CLOBs are shown in form fields and are not executed.

The application ID is intentionally not fixed in `deployments/default.json`; the APEX import process assigns an unused ID in workspace SABO. The new ID must be recorded during the import review.

## Page flow

- Dashboard → Change Register → Change Details.
- Dashboard and register create buttons open Create/Edit Change.
- Change Details links to the header form and opens modal child forms for each child table.
- The child forms close after save/delete, and detail reports refresh on the APEX dialog-closed event.

## Data integrity

Each child region is queried with `CHANGE_ID = :P4_CHANGE_ID`. Modal links pass the parent key and optional child primary key. Form DML writes only to the selected `MW_` table. Header DML relies on the database trigger for `CHANGE_REF`, timestamps, APEX user tracking, completion date, and history. The file upload item maps the BLOB and filename/MIME columns; a client action fills the stored file size from the selected file. Attachments are downloaded through the authenticated attachment form.

## Limitations pending live validation

The schema has not been inspected in this session because the SQL Developer connection list is empty. The APEXLang source and all SQL references therefore use the project DDL as the contract. Before import, compare those references with live metadata and correct any differences. Runtime behavior, actual authorization, BLOB download, and APEX account configuration still require target workspace validation.
