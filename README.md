# Claude Code Plugins

Claude Code skills and plugins, installable as a plugin marketplace.

## Install

Add this marketplace once (inside any Claude Code session):

```
/plugin marketplace add nickheise/claude-plugins
```

Then install the plugins you want:

```
/plugin install dist-builder@nickheise-plugins
/plugin install vault@nickheise-plugins
```

Browse available plugins anytime with `/plugin`.

## Plugins

| Plugin | Command | What it does |
|---|---|---|
| `dist-builder` | `/dist` | Builds a fresh production `dist/` folder (`index.html` + assets) with a relative base href, in any web project — detects the build tool (Vite, CRA, Parcel, webpack, SvelteKit, …) and package manager, and works identically on macOS, Linux, and Windows. |
| `vault` | `/checkpoint`, `/triage`, save-links | Routes each session to the right Obsidian vault (Personal, Anthem or Work) with a session-start hook, captures decisions, status and changelog as you work, and saves links to References. The vault-specific rules live in each vault's `CLAUDE.md` and `_rules/`, not here. |
