# Agent Permission and Execution Guidelines

## Core principle

Assume model output and external content can be manipulated. Enforce security
outside the model wherever possible.

## Permission design
- Grant only the tools required for the agent's task.
- Prefer read-only access for review agents.
- Scope repository and filesystem access to the relevant project.
- Avoid broad shell, network, cloud, and administrative permissions.
- Separate implementation credentials from review credentials.
- Use short-lived, task-scoped credentials where supported.

## Consequential actions
Require explicit human approval or deterministic policy checks before:
- production deployments;
- destructive file, database, or infrastructure changes;
- publishing or sending external communications;
- changing access controls;
- creating or merging pull requests when policy requires review;
- accessing or exporting sensitive data.

## Execution isolation
- Run untrusted code in an isolated environment.
- Restrict network egress and mounted host paths.
- Do not pass secrets into build/test environments unless required.
- Apply time, CPU, memory, and output limits.
- Capture audit logs while redacting sensitive values.

## Model output handling
- Parse structured output with a strict schema.
- Reject unexpected fields and invalid values.
- Use allowlists for commands, destinations, and identifiers.
- Never use string concatenation to create executable SQL or shell commands.
- Treat generated URLs, paths, and tool arguments as untrusted.

## Review-agent design
A security reviewer should generally have read-only repository access and no
deployment credentials. It should report proposed changes rather than apply
high-impact changes automatically.
