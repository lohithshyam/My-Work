# MY WORK – Development Change Tracker

## Purpose

An authenticated Oracle APEX application for recording enhancements, feedback, defects, and development work. Each change keeps its requirements, implementation notes, database and APEX objects, SQL/PLSQL, before/after code, tests, deployment notes, rollback scripts, attachments, and status history together under one `CHANGE_ID`.

## Environment

- Oracle APEX 26.2.1, workspace `SABO`, parsing schema `WKSP_SABO`
- Oracle Autonomous Database
- SQL Developer for VS Code 26.3.2 with bundled SQLcl 26.3.2 and APEXlang 26.2
- Project folder: `MY_WORK`
- Existing APEX applications 100 and 101 are out of scope

The APEXlang tree is in `apexlang/`. Its application ID is not pinned, so APEX assigns a new ID during import. Verify the assigned ID in the import review; the import plan is to create a new application, never to overwrite 100 or 101.

## Database objects

The project SQL defines seven `MW_` tables: `MW_CHANGE_HDR`, `MW_CHANGE_DETAILS`, `MW_CHANGE_OBJECTS`, `MW_CHANGE_SCRIPTS`, `MW_CHANGE_TESTING`, `MW_CHANGE_ATTACHMENTS`, and `MW_CHANGE_HISTORY`. It also defines a reference sequence, header audit/reference and history triggers, indexes, checks, foreign keys, and `MW_CHANGE_DASHBOARD_V`.

The current session could not inspect the live database: SQL Developer's connection view reports no configured connections, and SQLcl could not connect with the `WKSP_SABO` name. No DDL was executed by Codex. Treat the live schema as unverified until a working connection is available. Review [database installation notes](documentation/deployment/database-install-review.md) before any schema changes.

## Application pages

1. **Dashboard** — live change totals, pending-testing count, changes by type/status, recent changes, and quick create.
2. **Change Register** — searchable Interactive Report with links to each change.
3. **Create/Edit Change** — header form with constraint-backed select lists and automatic reference/audit tracking delegated to the database trigger.
4. **Change Details** — overview plus work details, database/APEX objects, scripts, tests, attachments, and history. Child records open in modal forms and the reports refresh when a modal closes.
5. **Work Detail** — add/edit/delete implementation notes.
6. **Changed Object** — add/edit/delete database and APEX object notes, including before/after code.
7. **Change Script** — add/edit/delete SQL/PLSQL text and rollback scripts. This application stores script text and does not execute it.
8. **Test Case** — add/edit/delete test scenarios and results.
9. **Attachment** — BLOB upload, metadata and authorized file download; deletion asks for confirmation.
10. **Global and Login pages** — copied from the matching APEX 26.2 minimal APEXlang example.

See [page inventory](documentation/requirements/page-inventory.md), [architecture](documentation/requirements/application-architecture.md), and [database-to-page mapping](documentation/requirements/database-page-mapping.md).

## Local APEXlang validation

The source follows the 26.2 component catalog and example application tree. Validate with SQLcl 26.3.2 without connecting to the database:

```text
apex validate -input "<absolute path to MY_WORK\apexlang>"
```

The latest result is recorded in `documentation/testing/apexlang-validation.log`. It must report `Validation successful`; remaining compiler deprecation warnings for the documented `regionBody` item slot are recorded there.

## Database installation

1. Use the actual `WKSP_SABO` connection to inspect the seven tables, columns, constraints, identity implementation, triggers, view, and indexes first.
2. If all objects are present and valid, do not run the install script.
3. If objects are missing, review the exact differences and obtain approval before executing DDL. The master script checks the session schema and refuses to proceed if any `MW_` object already exists.
4. Execute `database/install/install.sql` only once the target and missing-object plan have been reviewed and approved.
5. Inspect `USER_OBJECTS`, `USER_ERRORS`, and table metadata after execution.

The rollback script permanently removes tracker rows and BLOB attachments. It is separate from install and must never be run without explicit approval.

## APEX application import

1. Confirm the live database schema and compile all referenced objects.
2. Validate the source with SQLcl and review the generated application tree and proposed new application ID behavior.
3. Obtain separate approval to import.
4. Import `apexlang/` into workspace `SABO` using the documented `apex import -input` workflow and an active `WKSP_SABO` connection.
5. Confirm the new application ID and verify applications 100 and 101 were not changed.

No application import or live runtime testing has been performed in this session.

## How to use the application

1. Choose **Create Change**, enter a title, type, module, and short description, then save.
2. Open **Change Details** from the register.
3. Add work notes, objects, SQL/PLSQL and rollback text, test cases, and attachments from the relevant regions.
4. Update the header status; the existing history trigger records the transition.
5. Search by title or `MW-` reference in the register to retrieve the full technical record.
