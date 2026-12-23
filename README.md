# Employer & Worker Management System

A legacy Java Swing desktop application for managing employer and worker records, job assignments, work records, pricing and payment entries.

## Current repository status

This repository contains the visible Java Swing screens, model classes and image assets. A clean build from a fresh clone is **not yet verified**. Some tracked Java files import packages such as `com.cbozan.dao` and `com.cbozan.view`, but those packages are absent from the current tracked tree. The old ignore rules also excluded root-level `/com/` and `/icon/` folders, which may have prevented source files and assets from being committed.

The ignore rules have been corrected so these folders can be committed when recovered. Do not consider the application fully runnable until the missing source packages are restored and the project builds from a fresh clone.

## Main application areas

- Employer and worker registration
- Job and price management
- Work records and workgroup management
- Worker and employer payments
- Search, record display and login screens

## Technology visible in the source

- Java
- Java Swing
- JDBC
- PostgreSQL (documented by the original project; the exact DAO/database contract still needs verification)

## Database setup

Database setup instructions and a schema are intentionally not provided yet. The DAO implementation and its SQL statements are missing from the tracked source tree, so a schema written without those contracts could omit fields or tables used by the application and damage compatibility with an existing database.

After restoring the DAO/database package:
1. Confirm the actual database engine and connection settings.
2. Recover the exact table names, columns, constraints and SQL used by the DAO layer.
3. Add a versioned schema/migration that matches those contracts.
4. Document local connection configuration using environment variables or an untracked local file.

Never commit database passwords, API keys or real user data.

## Build and run

A reliable build command cannot be supplied yet because the repository has no Maven/Gradle build file and the imported DAO/view packages are missing. Once the complete source tree is restored, add a reproducible build configuration, document the supported Java version, and provide a clean build and test command.

## Security and production-readiness

Treat this as a learning/demo project until the following are addressed:

- Replace plaintext password handling with a modern password-hashing approach (Argon2id or bcrypt) and migrate existing accounts safely.
- Use prepared SQL statements for database operations.
- Validate user input in both UI and data-access layers.
- Keep database credentials outside source control.
- Avoid storing sensitive bank details unless absolutely necessary; mask them in the UI and restrict access.
- Add audit history for payment and record changes.
- Add automated tests for validation, persistence and payment calculations.

## Suggested next milestones

1. Restore all required `com.cbozan.*` source packages and application icons.
2. Add Maven configuration and a PostgreSQL integration-test setup after verifying the original database contract.
3. Refactor fixed-position Swing layouts to layout managers and a consistent visual theme.
4. Add tests for validation and financial calculations.
5. Add screenshots of the actual running application after the build is reproducible.

## License

See [LICENSE](LICENSE).
