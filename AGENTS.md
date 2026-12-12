# MY WORK project instructions

- Keep every database object name prefixed `MW_`.
- Do not connect to the production-like database to create or alter objects without explicit user approval for the reviewed install plan.
- Do not modify APEX applications 100 or 101. Import the tracker only as a new application after its source and validation results are reviewed and import is approved.
- Keep database scripts ordered under `database/`; preserve a rollback script and document its data-loss impact.
- Author APEX files using only APEXlang 26.2 component references/examples. Do not invent syntax. Validate with the supported SQLcl `apex validate` workflow before presenting an import plan.
- Do not store credentials, wallet files, connection passwords, or secrets in this repository.
- Update `README.md` and deployment notes whenever the schema or APEX source changes.
