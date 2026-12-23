# Employer & Worker Management System

A Java Swing desktop application for maintaining employer and worker records, job assignments, work records, pricing and payment entries. The original application also includes search and record-display screens.

## Project status

This repository currently contains legacy Java Swing source files and image assets. **A clean build from a fresh clone has not yet been verified.** Several source files import packages such as `com.cbozan.dao` and `com.cbozan.view`, but those package directories are not currently present in the tracked repository tree. The previous ignore rules also excluded the root `/com/` and `/icon/` directories, which may have prevented required source/assets from being committed.

Before treating this as a runnable portfolio project, restore the missing source packages and required assets, then add a reproducible build configuration and tests.

## Core modules

- **Employers:** employer contact and business records
- **Workers:** worker contact details and profile records
- **Jobs:** employer-linked job records, descriptions and pricing
- **Work records:** worker/job activity tracking
- **Payments:** worker and employer payment entries
- **Search and display:** browse existing employer, worker and job records
- **Login:** desktop sign-in screen

## Technology

- Java
- Java Swing (desktop UI)
- JDBC
- PostgreSQL (database)

## Database setup

1. Create a PostgreSQL database for the application.
2. Apply the SQL in [database-schema.sql](docs/database-schema.sql).
3. Configure the JDBC connection in the application's database configuration after restoring the missing DAO/database source package.
4. Add the PostgreSQL JDBC driver to the classpath.
5. Run the application's main class once the complete source tree is available.

Do not commit database passwords, API keys or real user data. Use environment variables or a local, untracked configuration file for credentials.

## Build and run

A complete build command cannot be supplied reliably yet because the tracked repository is missing imported application packages and does not currently include a Maven or Gradle build file. Once those files are restored, add a build tool configuration (preferably Maven), document the supported Java version and provide a repeatable test/build command.

## Security and production-readiness notes

This is a legacy desktop application and should be treated as a learning/demo project until the following are addressed:

- Replace plaintext password handling with a modern password-hashing approach (Argon2id or bcrypt) and migrate existing accounts safely.
- Use prepared SQL statements for all database operations.
- Validate user input on both the UI and data-access layers.
- Keep database credentials outside source control.
- Avoid storing sensitive bank details unless absolutely necessary; mask them in the UI and restrict access.
- Add audit history for payment and record changes.
- Add automated tests for validation, persistence and payment calculations.

## Suggested next milestones

1. Restore all required `com.cbozan.*` source packages and application icons.
2. Add Maven configuration and a PostgreSQL integration-test setup.
3. Refactor fixed-position Swing layouts to layout managers and a consistent visual theme.
4. Add tests for validation and financial calculations.
5. Add screenshots of the actual running application after the build is reproducible.

## License

See [LICENSE](LICENSE).
