
# Documentation Rules

## Documentation Principles

- Keep documentation clear, accurate, and practical.
- Write technical documentation in English.
- Document relevant behavior, decisions, and constraints.
- Avoid unnecessary documentation and duplication.
- Keep documentation consistent with the implementation.

## Project Documentation

- Maintain a README with relevant project information.
- Describe the application purpose and main capabilities.
- Document the technology stack.
- Document prerequisites and local execution instructions.
- Document required environment variables without exposing secrets.
- Describe how to build and test the application.

## API Documentation

- Prefer OpenAPI for REST API documentation.
- Document request and response contracts.
- Document authentication and authorization requirements.
- Include relevant status codes and error responses.
- Provide examples when they improve understanding.
- Keep API documentation consistent with actual behavior.

## Architecture Documentation

- Document significant architectural decisions.
- Explain relevant component responsibilities.
- Record important technical trade-offs and constraints.
- Use Architecture Decision Records when justified.
- Avoid unnecessary architectural diagrams and documents.

## Database Documentation

- Document relevant database requirements.
- Describe important relationships and data constraints.
- Document migration requirements when necessary.
- Explain non-obvious auditing and data retention behavior.

## Integration Documentation

- Document external service dependencies.
- Describe relevant integration contracts.
- Document required configuration and authentication.
- Describe important failure and retry behavior.

## Operational Information

- Document application configuration requirements.
- Describe required external services and dependencies.
- Document health checks and application monitoring capabilities.
- Communicate relevant deployment requirements to the project owner.
- Do not assume ownership of infrastructure documentation.

## Documentation Maintenance

- Update documentation when relevant behavior changes.
- Remove obsolete or misleading information.
- Never include real credentials, tokens, or sensitive data.
- Keep documentation proportionate to project complexity.
