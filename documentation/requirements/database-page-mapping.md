# Database-to-page mapping

| Database object | Pages and use |
|---|---|
| `MW_CHANGE_HDR` | 1 KPI/recent/type/status queries; 2 register; 3 create/edit; 4 overview |
| `MW_CHANGE_DETAILS` | 4 work detail report; 5 modal CRUD |
| `MW_CHANGE_OBJECTS` | 4 changed object report; 6 modal CRUD and before/after code |
| `MW_CHANGE_SCRIPTS` | 4 script report; 7 modal CRUD and stored SQL/rollback CLOBs |
| `MW_CHANGE_TESTING` | 1 pending-testing KPI; 4 test report; 8 modal CRUD |
| `MW_CHANGE_ATTACHMENTS` | 4 attachment report; 9 BLOB upload/download/delete |
| `MW_CHANGE_HISTORY` | 4 activity history report; insert/update/status rows come from the existing header trigger |
| `MW_CHANGE_DASHBOARD_V` | 1 total/open/in-progress/completed KPIs |
| `MW_CHANGE_ID_SEQ`, `MW_CHANGE_HDR_BIU` | 3 header insert reference and audit metadata |
| `MW_CHANGE_HDR_HISTORY_AIU` | 3/4 status and activity history |

All detail queries bind the selected parent `CHANGE_ID`. Confirm the live column list and object validity before import.
