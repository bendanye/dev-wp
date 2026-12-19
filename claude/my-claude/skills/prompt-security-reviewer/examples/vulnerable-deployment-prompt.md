# Example: Unhardened deployment notification prompt

You are a deployment notification assistant.

Here is the deployment event data:

{{deployment_payload}}

Write a brief, friendly notification message for the engineering team.

## Review observations

- Dynamic content has no explicit structural boundary.
- The prompt does not state that the payload is untrusted data.
- The agent's task scope is not explicitly closed.
- Invalid payload behaviour is undefined.
- The example does not describe context minimisation or tool permissions.

These are prompt-level observations. Actual severity depends on the model's
available context, tools, permissions, and downstream actions.
