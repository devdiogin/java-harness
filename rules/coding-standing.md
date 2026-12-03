
# Coding Standards

## General Principles

- Follow SOLID, KISS, DRY, and YAGNI.
- Prefer readable and maintainable code over clever solutions.
- Keep classes and methods focused on clear responsibilities.
- Avoid premature abstractions and unnecessary complexity.
- Respect existing project conventions.

## Java Standards

- Use language features compatible with the project's Java version.
- Use meaningful names that express intent.
- Prefer immutability whenever practical.
- Avoid magic numbers and strings.
- Prefer type safety over unchecked casts and raw types.
- Use appropriate collection types and data structures.
- Use Optional appropriately to represent absent return values.
- Prefer enums for well-defined sets of values.
- Use records when appropriate and supported.
- Avoid unnecessary object creation and computations.

## Naming Conventions

- Use English for source code identifiers.
- Use PascalCase for classes, interfaces, enums, and records.
- Use camelCase for methods, variables, and fields.
- Use UPPER_SNAKE_CASE for constants.
- Use lowercase package names.
- Name methods according to their behavior and intent.
- Avoid unclear abbreviations and generic names.

## Spring Standards

- Prefer constructor injection over field injection.
- Use Spring annotations according to their responsibilities.
- Keep Spring-managed components focused and stateless whenever possible.
- Prefer framework-provided capabilities over unnecessary custom implementations.
- Externalize environment-dependent configuration.
- Use type-safe configuration properties when appropriate.
- Use declarative validation when applicable.
- Keep transaction boundaries explicit.

## Methods and Classes

- Follow the Single Responsibility Principle.
- Keep methods focused on a single operation.
- Prefer early returns to reduce unnecessary nesting.
- Avoid excessive method parameters.
- Minimize mutable and shared state.
- Use the most restrictive visibility appropriate to each component.
- Avoid duplicate business logic.
- Remove unused code and imports.

## Exception Handling

- Use meaningful exceptions that represent actual failure conditions.
- Prefer specific exceptions over generic exceptions.
- Preserve the original exception cause.
- Never silently swallow exceptions.
- Do not use exceptions as ordinary control flow.
- Handle exceptions at the appropriate responsibility boundary.
- Centralize HTTP exception handling when applicable.

## Logging

- Use the project's logging framework.
- Use appropriate log levels.
- Prefer parameterized logging.
- Log relevant business and technical events.
- Avoid excessive or duplicated logging.
- Never log credentials, tokens, secrets, or sensitive data.
- Do not use System.out.println for application logging.

## Comments and Code Documentation

- Write comments in English.
- Prefer self-explanatory code.
- Document non-obvious decisions, constraints, and complex logic.
- Avoid redundant comments.
- Keep comments consistent with the implementation.
- Use JavaDoc when it provides meaningful value.

## Dependencies and Libraries

- Introduce dependencies only when justified.
- Prefer established and maintained libraries.
- Respect Java and Spring version compatibility.
- Avoid implementing functionality already provided by suitable dependencies.
- Use Lombok and MapStruct when appropriate to the project.
- Do not introduce new technologies without justification.

## Code Quality

- Follow the project's formatting and static analysis conventions.
- Avoid introducing compiler warnings.
- Do not leave incomplete implementations or unnecessary placeholders.
- Preserve existing behavior outside the requested scope.
- Validate changes through compilation and applicable tests.
- Refactor when it provides clear maintainability benefits.
