
# Testing Rules

## Testing Principles

- Test observable behavior rather than implementation details.
- Prioritize business rules and critical application operations.
- Keep tests readable, independent, and repeatable.
- Follow Arrange, Act, Assert when appropriate.
- Avoid unnecessary testing complexity.
- Never weaken tests merely to make an implementation pass.

## Testing Tools

- Prefer JUnit for automated Java tests.
- Use Mockito when mocking is justified.
- Use Spring Boot testing capabilities when appropriate.
- Prefer Testcontainers when realistic infrastructure
  dependencies are required.
- Respect existing project testing conventions.

## Unit Testing

- Test business rules and isolated application behavior.
- Cover successful operations, invalid inputs, and failure scenarios.
- Test relevant boundary conditions.
- Mock external dependencies when appropriate.
- Avoid unnecessary Spring context initialization.

## Integration Testing

- Validate interactions between application components.
- Test database mappings, queries, and persistence behavior.
- Validate REST API contracts when appropriate.
- Test transaction behavior and data integrity.
- Validate external integrations using suitable test strategies.
- Prefer the production database engine when database-specific
  behavior must be validated.

## Security Testing

- Validate authentication and authorization.
- Test access to protected resources.
- Test unauthorized and forbidden operations.
- Verify that sensitive data is not exposed.

## Regression Testing

- Add regression tests for relevant bug fixes.
- Reproduce the failure condition before validating the correction.
- Preserve existing application behavior outside the requested scope.

## Test Organization

- Keep test organization consistent with production code.
- Use descriptive test names.
- Avoid duplicated and unnecessarily complex test setup.
- Keep test data explicit and controlled.
- Never use production credentials or production data in tests.

## Validation

- Run applicable tests before completing implementation.
- Report failed tests and validation limitations.
- Never claim that tests passed without execution evidence.
- Prefer meaningful test coverage over artificial coverage targets.
