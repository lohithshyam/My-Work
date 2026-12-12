# Page inventory

| Page | Name | Purpose | Main data |
|---|---|---|---|
| 1 | Dashboard | Live KPIs, charts, recent changes, quick create | `MW_CHANGE_DASHBOARD_V`, `MW_CHANGE_HDR`, `MW_CHANGE_TESTING` |
| 2 | Change Register | Search, filter, sort, and open change records | `MW_CHANGE_HDR` |
| 3 | Create/Edit Change | Insert/update change header | `MW_CHANGE_HDR` |
| 4 | Change Details | Overview and all related child records | All tracker tables |
| 5 | Work Detail | Modal note create/edit/delete | `MW_CHANGE_DETAILS` |
| 6 | Changed Object | Modal object/code create/edit/delete | `MW_CHANGE_OBJECTS` |
| 7 | Change Script | Modal script/rollback create/edit/delete | `MW_CHANGE_SCRIPTS` |
| 8 | Test Case | Modal test create/edit/delete | `MW_CHANGE_TESTING` |
| 9 | Attachment | Modal BLOB upload/download/delete | `MW_CHANGE_ATTACHMENTS` |
| 0 | Global Page | APEX global page scaffold | None |
| 9999 | Login Page | Oracle APEX Accounts login | APEX authentication |

Every write process is bound to the authenticated user. The app records script text only; it has no process that executes user-supplied SQL or PL/SQL.
