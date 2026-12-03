
# Security Rules

## Security Principles

- Apply security throughout application development.
- Follow the principle of least privilege.
- Deny access by default where appropriate.
- Follow applicable OWASP security recommendations.
- Never rely exclusively on client-side security controls.

## Authentication

- Use Spring Security when authentication is required.
- Prefer established authentication standards and mechanisms.
- Select authentication strategies according to project requirements.
- Use secure password hashing algorithms.
- Validate authentication tokens and expiration.
- Never implement custom cryptographic algorithms.

## Authorization

- Enforce authorization at appropriate application boundaries.
- Validate access to individual resources.
- Prevent privilege escalation and unauthorized data access.
- Never trust permissions supplied directly by clients.
- Apply role-based or permission-based access when appropriate.

## Input and Request Security

- Validate all untrusted input.
- Use parameterized database queries.
- Prevent mass assignment of protected fields.
- Protect against applicable injection vulnerabilities.
- Configure CORS according to trusted origins.
- Apply CSRF protection according to the authentication strategy.
- Apply request limits when justified.

## Sensitive Data

- Never expose passwords, credentials, tokens, or secrets.
- Never commit secrets to version control.
- Externalize sensitive configuration.
- Return only authorized and necessary information.
- Encrypt sensitive data when required.
- Avoid sensitive information in logs and exception messages.
- Protect personal data according to applicable privacy requirements.

## Dependency Security

- Prefer maintained and trusted dependencies.
- Identify and address relevant dependency vulnerabilities.
- Avoid unnecessary security-sensitive dependencies.
- Respect compatibility with the project's technology stack.

## Security Configuration

- Use secure configuration defaults.
- Avoid unnecessary public endpoints.
- Restrict access to management and monitoring endpoints.
- Avoid exposing debugging information in production.
- Require secure transport for sensitive communications.

## Security Validation

- Test authentication and authorization behavior.
- Test unauthorized access to protected resources.
- Validate protection against relevant security vulnerabilities.
- Report identified security risks to the project owner.
- Never bypass security controls merely to simplify implementation.
