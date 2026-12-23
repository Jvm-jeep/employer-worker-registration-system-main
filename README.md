# Employer & Worker Management System

A Java Swing desktop application for managing employer and worker records, job assignments, work records, pricing and payment entries.

## Restored source

The missing application packages have been restored from the original public project, [cbozan/employer-worker-registration-system](https://github.com/cbozan/employer-worker-registration-system), at commit `c23e109d0e4b644df81c1a7763d2ffd78448a1d9`. The original MIT licence and copyright notice are retained in [LICENSE](LICENSE).

The restored tree includes the DAO, entity, exception, main, UI component, display, helper, record and add-panel packages. Existing root-level Java files are being moved into their matching package directories, and the original image assets are being placed under `src/icon`.

## Requirements

- Java 17+
- Maven 3.8+
- PostgreSQL database
- PostgreSQL JDBC driver (resolved by Maven)

## Build

```bash
mvn clean package
```

## Run

Configure the environment variables shown in [`.env.example`](.env.example), then run:

```bash
mvn exec:java
```

The app's legacy DAO layer expects the original PostgreSQL table contract. The repository does not yet include a verified database migration, so connect only to a disposable/local database until the schema has been recovered and checked against every DAO query.

## Environment configuration

- `DB_URL`: JDBC URL. Defaults to `jdbc:postgresql://localhost:5432/employer_worker_db`.
- `DB_USERNAME`: database username. Defaults to `postgres`.
- `DB_PASSWORD`: required database password. Never commit a real value.

## Important limitations

- The original application is a legacy Swing/JDBC project. Restoring the source does not by itself prove database compatibility or production readiness.
- The legacy login table/column contract is `auth(username, pass)`; confirm it against your actual database before use.
- The login query now uses a prepared statement, but the legacy password storage model still needs migration to a strong password hash.
- Other original DAO queries should receive a dedicated SQL/security review before production use.
- No claim of successful build or live database testing is made until CI/local verification completes.

## License

MIT. See [LICENSE](LICENSE) for the original copyright and terms.
