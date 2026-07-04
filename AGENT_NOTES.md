# Agent Error Prevention Notes

## Skill Path Alias Expansion

- Error pattern: A skill file was first read from the wrong expanded root path (`r1/using-superpowers`) even though the available skill entry pointed to `r0/using-superpowers`.
- Correct rule: Expand the exact root alias shown in the skill list before reading `SKILL.md`; do not infer that a similarly named system path exists.
- Prevention check: Before reading a skill file, map the short path prefix (`r0`, `r1`, `r2`, `r3`) against the skill roots table and verify the resulting absolute path.

## Ripgrep Patterns That Start With Dashes

- Error pattern: `rg` treated a search pattern beginning with `--` as a command-line flag.
- Correct rule: Use `rg -e "pattern"` whenever a pattern may start with a dash, such as CSS custom properties (`--bg:`).
- Prevention check: For `rg` scans over CSS variables or other dash-prefixed text, include `-e` for each pattern before running the command.

## Local Server Verification In Sandbox

- Error pattern: Running a local preview server inside the sandbox failed with `PermissionError: [Errno 1] Operation not permitted` when binding to `127.0.0.1`.
- Correct rule: Local port binding may require escalated execution in this environment, even for loopback-only preview servers.
- Prevention check: If a sandboxed server run fails while creating a socket, rerun the same short timeout command with `sandbox_permissions: require_escalated` and verify an HTTP 200 for the target page.

## GitHub HTTPS Push In Non-Interactive Shells

- Error pattern: Pushing to a GitHub HTTPS remote failed with `could not read Username for 'https://github.com': No such device or address`.
- Correct rule: In this environment, prefer an authenticated SSH remote when an SSH key is available; HTTPS push cannot prompt for credentials.
- Prevention check: If HTTPS push fails for missing credentials, run `git ls-remote git@github.com:OWNER/REPO.git`; when it exits 0, switch `origin` to the SSH URL and push again.
