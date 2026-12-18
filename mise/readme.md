# mise

`.config/mise/config.toml` is my global mise config, stowed into `~/.config/mise`.

## Sandbox kit

`mise.yaml` and `mise.dockerfile` are a
[Docker Sandboxes kit](https://github.com/docker/sandbox-kit-spec) (schema v3,
`kind: mixin`) that installs mise in an `sbx` sandbox and runs `mise install`
for the opened repo:

    sbx run copilot --kit ./mise .
    sbx run claude --kit ./mise --kit ./agent .

- On every sandbox start, before the agent launches, it trusts the
  workspace's mise config and runs `mise install`. It does nothing if the
  repo has no mise config. A failed install is reported but doesn't stop
  the sandbox; run `mise install` to retry.
- mise's shims are put first on `PATH` for bash, so the pinned tool versions
  win over the ones in the sandbox image. Variables from `[env]` in
  `mise.toml` are not applied.
- The global config above is not used in the sandbox; only the repo's
  `mise.toml` (or `.tool-versions`) counts.
- Network access is granted for mise and common tools (node, go, rust, java,
  maven, npm, pip and cargo packages). If a tool's download is blocked, allow
  its host with `sbx policy allow network`.

Change the mise version with `--kit-arg miseVersion=<version>`.
