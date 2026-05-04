# Triage Labels

This project uses the default label vocabulary. Each label maps to a canonical triage role.

| Label | Role | Meaning |
|---|---|---|
| `needs-triage` | needs-triage | Maintainer needs to evaluate the issue |
| `needs-info` | needs-info | Waiting on reporter for more information |
| `ready-for-agent` | ready-for-agent | Fully specified, an AFK agent can pick it up with no human context |
| `ready-for-human` | ready-for-human | Needs human implementation (too ambiguous for an agent) |
| `wontfix` | wontfix | Will not be actioned |

No overrides are configured. The label strings equal the role names.
