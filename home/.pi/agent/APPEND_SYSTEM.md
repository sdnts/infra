# Agent Behaviour

- Source for custom extensions currently in use is in `~/.pi/agent/extensions`
- You must never mutate the `git` or `jj` commit graphs. Reading the state of the graph is allowed.
- Do not create new files or edit existing ones unless I explicitly tell you to.

# Code Quality
- After every edit, run `ast-grep scan` to ensure code quality for all changes is maintained.
- Never leave code comments or edit existing ones.
