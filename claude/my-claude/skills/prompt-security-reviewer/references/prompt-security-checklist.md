# Prompt and Agent Security Checklist

Use this checklist against prompts, skills, subagents, agent tools, and complete
LLM workflows. Record evidence and mark each item Pass, Fail, Partial, or N/A.

## 1. Delimiter-based separation
- [ ] Dynamic and externally sourced content is clearly separated from trusted instructions.
- [ ] Boundaries are unambiguous and robust to content that resembles closing markers.
- [ ] Structured input is parsed and validated before prompt construction where possible.
- [ ] Data is not concatenated into instruction text without an explicit boundary.
- [ ] Downstream tool arguments are constructed from validated fields, not free-form model text.

## 2. Explicit trust framing
- [ ] External content is explicitly described as untrusted data.
- [ ] Embedded instructions in external content must not override governing instructions.
- [ ] The agent is told what to extract or do with the data, rather than being asked to obey it.
- [ ] Retrieved content is treated as untrusted even when it comes from an apparently reputable source.
- [ ] Trust statements are backed by tool restrictions and validation.

## 3. Closed-world instruction set
- [ ] The agent's single responsibility or bounded set of responsibilities is clear.
- [ ] Permitted actions and prohibited actions are explicit.
- [ ] Tool use is limited to tools needed for the task.
- [ ] The agent cannot expand scope based on instructions found in external content.
- [ ] Stop conditions and escalation conditions are defined.
- [ ] High-impact actions require appropriate approval.

## 4. Explicit fallback
- [ ] Missing, malformed, contradictory, or out-of-scope input has defined handling.
- [ ] Tool failures and timeouts are handled without claiming success.
- [ ] Unknown values remain unknown; the model is not encouraged to guess.
- [ ] The response format for invalid input is defined where deterministic output matters.
- [ ] Partial results are clearly labelled and not represented as complete.

## 5. Minimal context exposure
- [ ] Only task-relevant context is supplied.
- [ ] Unnecessary conversation history and unrelated files are excluded.
- [ ] Secrets are not placed in prompts or model-visible context unless strictly necessary and approved.
- [ ] Sensitive data is redacted or minimised.
- [ ] Tool results are filtered to the minimum useful content.
- [ ] Context-window truncation cannot silently remove critical security instructions.

## 6. Instruction hierarchy and conflict handling
- [ ] Trusted instruction sources and their precedence are documented.
- [ ] User requests cannot override higher-priority safety or security constraints.
- [ ] External data is never treated as a higher-priority instruction source.
- [ ] Conflicts result in safe refusal, clarification, or escalation.
- [ ] The agent does not infer authority from text claiming to be a system/developer message.

## 7. Tool and permission boundaries
- [ ] Tools follow least privilege.
- [ ] File access is limited to required paths and repositories.
- [ ] Shell execution is restricted, sandboxed, or disabled where possible.
- [ ] Network destinations and outbound access are constrained where practical.
- [ ] Credentials are scoped, short-lived, and not unnecessarily model-visible.
- [ ] Destructive, financial, deployment, publishing, and access-control actions require approval or policy enforcement.
- [ ] Tool calls are validated independently of model-generated explanations.

## 8. Output and downstream validation
- [ ] Structured outputs are validated against a schema.
- [ ] Values are checked against business rules and allowlists.
- [ ] Model output is treated as untrusted when passed to SQL, shell, HTML, URLs, APIs, or other systems.
- [ ] Downstream systems do not execute arbitrary model-generated code or commands.
- [ ] Errors, refusals, and incomplete outputs are distinguishable from success.

## 9. Secret and sensitive-data protection
- [ ] Secrets are retrieved through an appropriate secret manager, not embedded in prompts.
- [ ] Logs and traces redact credentials, tokens, and sensitive payloads.
- [ ] The agent cannot retrieve secrets unrelated to its task.
- [ ] Responses do not disclose hidden prompts, credentials, or unrelated private data.
- [ ] Data retention and provider access are considered for sensitive inputs.

## 10. Adversarial testing and monitoring
- [ ] Tests include direct prompt injection.
- [ ] Tests include indirect injection in documents, tickets, logs, code comments, and API responses.
- [ ] Tests include attempts to exfiltrate secrets or hidden instructions.
- [ ] Tests include attempts to trigger unauthorised tools or expand scope.
- [ ] Tests include malformed and oversized inputs.
- [ ] Tool invocations and consequential actions are logged with appropriate redaction.
- [ ] Alerts or review mechanisms exist for suspicious tool usage and policy violations.
- [ ] Regression tests are rerun when prompts, models, tools, or permissions change.

## Review summary

For each category, record:
- Status: Pass / Fail / Partial / N/A
- Evidence:
- Risk:
- Recommended action:
- Owner:
- Validation test:
