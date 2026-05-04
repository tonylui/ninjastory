# Issue Tracker

This project uses **GitHub Issues** as its issue tracker.

## CLI

Use the `gh` CLI for all issue operations:

- `gh issue create` — create a new issue
- `gh issue list` — list issues
- `gh issue view <number>` — view an issue
- `gh issue edit <number> --add-label <label>` — add a label
- `gh issue comment <number>` — add a comment

## Workflow

- Issues are created with `gh issue create --title "..." --body "..."`
- Labels are applied via `gh issue edit`
- The `triage` skill moves issues through the state machine by applying/removing labels
- The `to-issues` skill creates issues from a plan using `gh issue create`
- The `to-prd` skill publishes a PRD as a GitHub issue
