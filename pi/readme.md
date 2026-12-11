# pi

Config for the [pi coding agent](https://github.com/badlogic/pi-mono), stowed into `~/.pi/agent`.

- `settings.json`: user settings ([reference](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/settings.md))
- `AGENTS.md`: global instructions loaded in every project

Stow with `--no-folding` so `~/.pi/agent` stays a real directory. pi writes
`auth.json` and sessions there, and they must not end up in this repo:

    stow --no-folding pi

Put extensions, skills, prompts and themes in `.pi/agent/{extensions,skills,prompts,themes}/`.
