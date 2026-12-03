
# Database Rules

## Database Design

- Design database models according to business requirements.
- Use appropriate data types, constraints, and relationships.
- Maintain referential integrity.
- Enforce data integrity at both application and database levels.
- Prefer normalization unless denormalization is justified.
- Avoid unnecessary relationships and database complexity.
- Use appropriate precision for financial values.

## Persistence

- Use Spring Data JPA and Hibernate when appropriate.
- Keep persistence operations within repositories.
- Prefer explicit and predictable relationship mappings.
- Avoid unnecessary eager loading.
- Use cascading operations deliberately.
- Avoid unnecessary database round trips.
- Use JDBC or native SQL when justified.

## Query Performance

- Avoid N+1 query problems.
- Retrieve only the data required by each operation.
- Use projections when appropriate.
- Use parameterized queries.
- Perform pagination, filtering, and sorting at the database level.
- Create indexes based on actual query patterns.
- Analyze execution plans when investigating performance problems.
- Avoid unnecessary full table scans.
- Use batch operations for large data processing when appropriate.
- Never sacrifice data integrity for performance.

## Transactions

- Define transaction boundaries at the service layer.
- Keep transactions focused and as short as practical.
- Use read-only transactions when appropriate.
- Ensure atomicity for related database operations.
- Consider concurrency and transaction isolation requirements.
- Use optimistic or pessimistic locking when justified.
- Avoid external network calls within database transactions
  whenever possible.

## Database Migrations

- Prefer Flyway or Liquibase for database schema management.
- Version database schema changes.
- Never modify previously applied migrations.
- Avoid automatic schema modifications in production.
- Evaluate destructive changes and data migration risks.
- Request approval before destructive database operations.

## Auditing

- Prefer auditing when business operations require traceability.
- Track creation and modification timestamps when appropriate.
- Track responsible users when required.
- Preserve historical changes for critical business operations.
- Prevent unauthorized modification of audit information.
- Never expose sensitive data through audit records.

## Soft Delete

- Prefer soft delete when business requirements justify
  retaining deleted records.
- Exclude deleted records from ordinary queries.
- Consider relationships, unique constraints, and restoration.
- Use physical deletion when required by business, privacy,
  or data retention requirements.
- Never apply soft delete indiscriminately.

## Data Protection

- Never store plaintext passwords.
- Protect sensitive data according to its classification.
- Avoid exposing sensitive information through queries or logs.
- Follow applicable data retention requirements.
- Never perform destructive database operations without authorization.
