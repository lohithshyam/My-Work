# Deployment guide

## Current state

The APEXlang source is locally validated. The SQL Developer extension reports no configured database connection in this session, and SQLcl cannot connect using the `WKSP_SABO` connection name. Live schema inspection, SQL execution, import, and runtime testing remain pending.

## Deploy sequence

1. Restore/select the registered `WKSP_SABO` connection and inspect existing objects read-only.
2. If the schema is complete, proceed without DDL. If objects are missing, review the exact missing list and approve any install action.
3. Run the documented schema install only after approval, then check `USER_OBJECTS`, `USER_ERRORS`, constraints, and expected column metadata.
4. Run `apex validate -input "<absolute path>\MY_WORK\apexlang"` with bundled SQLcl.
5. Present the validated APEX source, workspace, target schema, and newly assigned application ID behavior for import approval.
6. After approval, use SQLcl `apex import -input "<absolute path>\MY_WORK\apexlang"` while connected to `WKSP_SABO`.
7. Confirm the new application ID in SABO and verify applications 100 and 101 are unchanged.
8. Complete the runtime checklist with a disposable record only after approval.

Do not run the database rollback script as part of deployment. It removes tracker data and BLOB attachments.
