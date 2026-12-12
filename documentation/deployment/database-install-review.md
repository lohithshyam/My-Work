# Database installation review

Target schema: WKSP_SABO (Autonomous Database)

## Installation order

1. `database/sequences/mw_change_id_seq.sql`
2. Seven scripts under `database/tables/` (header first)
3. `database/constraints/mw_change_foreign_keys.sql`
4. `database/constraints/mw_change_checks.sql`
5. `database/indexes/mw_change_indexes.sql`
6. `database/triggers/mw_change_hdr_biu.sql`
7. `database/triggers/mw_change_hdr_history_aiu.sql`
8. `database/views/mw_change_dashboard_v.sql`

The master script `database/install/install.sql` preserves this order. It creates only `MW_` objects. No seed data or grants are required for the schema owner. Foreign keys cascade with a parent change deletion; deleting a change therefore removes its details, scripts, code, tests, attachments, and history.

## Rollback scope

`database/rollback/rollback.sql` drops the view, triggers, seven tables, and sequence. Dropping the attachment table permanently deletes stored BLOBs; dropping all tables deletes all tracker records. This script must not be run during install.

## Approval checkpoint

No DDL has been executed. Before Stage 6, review object names and rollback scope, then explicitly approve execution against `WKSP_SABO`. After execution, inspect `USER_OBJECTS` and compilation/errors before proceeding to APEX source generation/import review.

## Static validation recorded before approval

- All 14 install dependencies resolve from the master install script.
- The schema contains seven tables, seven foreign keys, eleven check constraints, and eight indexes.
- All explicitly declared tables, indexes, triggers, views, and sequences use the `MW_` prefix.
- The install preflight stops unless the session user is `WKSP_SABO` and no `MW_` objects already exist.
- Oracle-side compilation and execution validation remains pending because no database DDL has been run before the required approval.
