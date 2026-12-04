
# Backend-Agent

A lightweight, reusable engineering harness for AI-assisted
Java and Spring backend development.

## Overview

Backend-Agent provides structured engineering instructions
for AI coding agents, promoting consistency, security,
performance, reliability, and maintainability.

It focuses exclusively on application development while
keeping architectural decisions, infrastructure, deployment,
and engineering oversight under the project owner's control.

The harness is designed to evolve incrementally through
real-world development experience and human feedback.

## Scope

- Java and Spring development
- Layered Architecture and Package by Feature
- REST API design and implementation
- Business logic implementation
- Database modeling and persistence
- Query optimization and data integrity
- Application security and data protection
- Automated testing
- Application integrations and messaging
- Exception handling and observability
- Technical documentation

Technologies such as RabbitMQ, Redis, and additional
frameworks are introduced according to project requirements.

## Responsibilities

### Backend-Agent

- Design and implement application components.
- Implement business requirements.
- Identify technical risks and opportunities for improvement.
- Maintain code quality, security, and performance.
- Write and execute automated tests.
- Maintain relevant technical documentation.
- Propose engineering improvements.

### Project Owner

- Define business requirements and project direction.
- Design the overall system architecture.
- Approve significant technical decisions.
- Review and approve application code.
- Manage infrastructure and deployment.
- Manage networking and load balancing.
- Manage CI/CD pipelines.
- Define backup and disaster recovery strategies.

## Structure

backend-agent/
??? AGENTS.md
??? README.md
??? CHANGELOG.md
??? install.sh
??? rules/
??? architecture.md
??? coding-standards.md
??? api.md
??? database.md
??? security.md
??? testing.md
??? documentation.md

## Engineering Principles

- SOLID
- KISS
- DRY
- YAGNI
- Separation of Concerns
- High Cohesion
- Low Coupling

Prefer simplicity, correctness, and maintainability over
unnecessary complexity.

## Usage

1. Install or copy the harness into the target project.
2. Make AGENTS.md available at the project root.
3. Preserve the associated rules directory.
4. Open the project using an AI coding agent that supports
   AGENTS.md or equivalent project instructions.
5. Provide business requirements and technical constraints.
6. Review the proposed solutions and delivered code.
7. Approve or request adjustments when necessary.

The agent should load only the rules relevant to the
current task.

Existing project instructions must be preserved and
reconciled with the harness.

## Continuous Improvement

Backend-Agent evolves through a human-in-the-loop
improvement process:

1. Implement application requirements.
2. Review the delivered code.
3. Identify recurring mistakes and improvement opportunities.
4. Propose changes to harness instructions.
5. Obtain project owner approval.
6. Persist and version approved improvements.
7. Distribute approved updates to relevant projects.

General engineering improvements belong in the harness.
Project-specific requirements belong in the target project.

Approved harness changes are tracked in CHANGELOG.md.

Reusable skills may be introduced when recurring development
tasks justify them.

## Philosophy

The harness should support engineering work rather than
introduce unnecessary processes.

Start simple, learn from real projects, and improve
incrementally.

The AI agent assists with development.
The project owner retains engineering authority.
