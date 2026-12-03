
# API Rules

## REST Principles

- Follow REST architectural principles.
- Design endpoints around business resources.
- Use HTTP methods according to their intended semantics.
- Keep requests stateless.
- Maintain consistent and predictable API contracts.
- Prefer standard HTTP capabilities over custom conventions.

## Endpoint Design

- Use nouns instead of verbs for resource endpoints.
- Use plural resource names.
- Use lowercase paths and kebab-case for multi-word resources.
- Use path parameters to identify resources.
- Use query parameters for filtering, sorting, and pagination.
- Avoid unnecessary endpoint nesting.
- Use explicit action endpoints when business operations cannot
  be naturally represented through standard resource operations.
- Introduce API versioning when required by compatibility needs.

## HTTP Methods

- GET: Retrieve resources without modifying state.
- POST: Create resources or execute non-idempotent operations.
- PUT: Replace a resource using idempotent semantics.
- PATCH: Partially update a resource.
- DELETE: Remove a resource according to business requirements.

## HTTP Status Codes

- 200 OK: Successful operation with a response body.
- 201 Created: Successfully created resource.
- 202 Accepted: Accepted asynchronous operation.
- 204 No Content: Successful operation without a response body.
- 400 Bad Request: Invalid request.
- 401 Unauthorized: Missing or invalid authentication.
- 403 Forbidden: Insufficient permissions.
- 404 Not Found: Resource not found.
- 409 Conflict: Conflict with the current resource state.
- 422 Unprocessable Content: Semantically invalid request.
- 429 Too Many Requests: Rate limit exceeded.
- 500 Internal Server Error: Unexpected server failure.
- 503 Service Unavailable: Temporary service unavailability.

Use the most appropriate status code for each operation.

## Request and Response Contracts

- Use explicit DTOs for API requests and responses.
- Never expose persistence entities directly.
- Separate request and response DTOs when appropriate.
- Return only the fields required by the operation.
- Never expose credentials, secrets, or unauthorized sensitive data.
- Use consistent naming, data types, and serialization formats.
- Use ISO 8601 for date and time representations.
- Avoid unnecessary generic response wrappers.

## Validation

- Validate incoming requests at the application boundary.
- Use Jakarta Bean Validation when supported by the project.
- Validate business rules within the business layer.
- Reject invalid or unauthorized input.
- Do not rely on client-side validation.
- Prevent unauthorized modification of protected fields.
- Return clear and actionable validation errors.

## Error Handling

- Centralize HTTP exception handling.
- Prefer Problem Details (RFC 9457) when supported.
- Maintain a consistent error response structure.
- Use meaningful error codes when required by API consumers.
- Include field-level validation errors when applicable.
- Never expose stack traces, SQL statements, or internal
  implementation details in API responses.

## Pagination, Filtering, and Sorting

- Paginate potentially large collections.
- Define reasonable default and maximum page sizes.
- Validate pagination, filtering, and sorting parameters.
- Use deterministic sorting for paginated results.
- Perform filtering, sorting, and pagination at the database
  level whenever appropriate.
- Avoid returning unbounded result sets.
- Use cursor-based pagination when justified by performance
  or consistency requirements.

## API Security

- Enforce authentication and authorization where required.
- Validate access to individual resources and operations.
- Never rely exclusively on client-provided identifiers
  or permissions.
- Protect sensitive data in requests and responses.
- Apply request size limits and rate limiting when justified.

## API Compatibility

- Avoid unnecessary breaking changes.
- Preserve existing contracts whenever possible.
- Discuss breaking changes with the project owner.
- Document deprecated endpoints and migration requirements.
- Ensure retryable operations are idempotent when necessary.

## API Documentation

- Document REST APIs using OpenAPI when applicable.
- Describe endpoints, parameters, request bodies, and responses.
- Document authentication and authorization requirements.
- Include relevant error responses.
- Keep API documentation consistent with the implementation.
