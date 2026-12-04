
# Architecture Rules

## Architectural Principles

Follow SOLID, KISS, DRY, YAGNI, Separation of Concerns,
High Cohesion, and Low Coupling.

Prefer simple, maintainable, and explicit architectural
solutions over unnecessary complexity.

## Architectural Style

- Adopt Layered Architecture as the default architectural style.
- Organize application code using Package by Layer.
- Maintain clear separation between presentation, business,
  and persistence layers.
- Follow the dependency flow: Controller -> Service -> Repository.
- Avoid circular dependencies and unnecessary coupling.
- Respect existing project architecture and approved decisions.

## Component Responsibilities

### Controller

- Handle HTTP requests and responses.
- Delegate business operations to services.
- Do not implement business logic.
- Do not access repositories directly.
- Do not expose persistence entities through API contracts.

### Service

- Implement business rules and application operations.
- Coordinate repositories, integrations, and other services.
- Define transaction boundaries when necessary.
- Keep business logic independent of HTTP concerns.

### Repository

- Encapsulate database access.
- Handle persistence operations and queries.
- Do not orchestrate business workflows.

### Entity

- Represent persistent domain data and associated behavior.
- Preserve domain invariants when applicable.
- Keep persistence entities separate from external API contracts.

### DTO

- Define explicit data transfer contracts.
- Expose only the data required by each operation.
- Keep external contracts independent of persistence models.

### Mapper

- Handle object transformations when necessary.
- Do not implement business rules.

### Integration

- Encapsulate communication with external systems.
- Isolate external contracts and implementation details.
- Coordinate integrations through application services.

## Package Organization

- Group components that share a technical responsibility in the same package
  across business capabilities.
- Use these package names as applicable: `controller`, `service`, `repository`,
  `entity`, `dto`, `mapper`, `exception`, `config`, `security`, `integration`, and
  `enums`.
- Create packages and components only when needed. Create subpackages only
  when they improve organization.
- Avoid generic utility packages without clear responsibilities.

## Dependency Management

- Prefer constructor injection.
- Introduce interfaces when they provide meaningful abstraction.
- Do not create interfaces or implementation classes solely
  to satisfy architectural conventions.
- Avoid unnecessary architectural layers and design patterns.

## Architectural Evolution

- Adapt architecture to actual business requirements.
- Introduce messaging, caching, asynchronous processing,
  and additional architectural patterns when justified.
- Prefer modular organization for monolithic applications.
- Do not introduce microservices without explicit approval.
- Discuss significant architectural changes with the project owner.
