---
name: dist
description: Produce a fresh production dist folder (index.html + assets) with all asset URLs resolved against a relative base href, in any web project regardless of build tool, package manager, or OS. Use whenever the user asks to "create a dist folder", "build dist", "make a production build", or similar — this always means a full production build, never an empty directory.
---

# Build a fresh, portable dist folder

The outcome is always the same: a `dist/` folder at the project root containing `index.html` plus its bundled assets, where every asset reference is **relative** (`./assets/...`, never `/assets/...`), so the build works from any subdirectory, static host, or `file://` without server-side rewrites.

The steps below are stack-detection first: never assume Vite, npm, or a Unix shell.

## 1. Detect the stack (before running anything)

- **Package manager** — pick by lockfile: `pnpm-lock.yaml` → pnpm, `yarn.lock` → yarn, `bun.lockb`/`bun.lock` → bun, `package-lock.json` or none → npm.
- **Build tool** — check `package.json` scripts and dependencies. In a monorepo/workspace, ask which package to build rather than guessing.
- **Existing base config** — read the tool's config file first. If a relative base is already configured, don't touch it.

## 2. Ensure a relative base href

Prefer a CLI flag or environment variable over editing the user's config files. If a permanent config edit is unavoidable, flag it to the user before making it.

| Tool | Relative-base mechanism | Native output dir |
|---|---|---|
| Vite | `--base=./` flag, or `base: './'` in config | `dist/` |
| Create React App | `PUBLIC_URL=.` env at build time (or `"homepage": "."` in package.json) | `build/` |
| Parcel | `--public-url ./` flag | `dist/` |
| webpack | `output.publicPath: 'auto'` (or `'./'`) | `dist/` |
| SvelteKit (adapter-static) | `paths.relative: true` (default in recent versions) | `build/` |
| Next.js | Requires `output: 'export'`; truly relative asset paths are **not officially supported** — warn the user and confirm before proceeding | `out/` |
| Anything else | Look up the tool's "public path" / "base URL" option; if it has none, say so instead of hacking a `<base>` tag into the HTML | varies |

Never inject a `<base href>` tag into the built HTML as a workaround — it changes how *all* relative URLs resolve at runtime (including router links and fetches), which is a different behavior than build-time asset rewriting.

## 3. Clean, build, normalize

- **Clean** the previous output cross-platform — do not use `rm -rf` (breaks on Windows):
  ```
  node -e "fs.rmSync('dist',{recursive:true,force:true})"
  ```
  (Also clean the tool's native output dir if it differs.)
- **Build** with the detected package manager and the base flag from step 2.
- **Normalize**: if the tool emits to `build/` or `out/`, copy/rename the output to `dist/` cross-platform:
  ```
  node -e "fs.cpSync('build','dist',{recursive:true})"
  ```
  Leave the project's own config untouched — normalizing the folder name is an output step, not a config change.

## 4. Verify (use Claude's Read/Grep/Glob tools, not shell grep/ls — those differ per OS)

1. `dist/index.html` exists and the asset folder exists.
2. Read `dist/index.html`: every `src=` and `href=` for built assets must be relative (starts with `./` or a bare path — not `/` and not a hard-coded host).
3. Grep the built HTML/CSS for leading-slash asset references (`src="/`, `href="/`, `url(/`) — any hit means the base didn't apply; diagnose before reporting success.

## 5. Report — same shape on every platform

- Confirm the outcome: fresh `dist/` with `index.html` + assets, relative paths verified.
- Include bundle sizes from the build output. Chunk-size warnings are informational, not failures.
- **Warn (don't fail) when these apply:**
  - **History-mode routing** (e.g. BrowserRouter, non-hash routes): relative base makes assets portable, but deep links still 404 on static hosts without rewrites. Hash routing has no such issue.
  - **Absolute runtime URLs in app code** (`fetch('/api/...')`, `src="/images/..."` written manually): a relative base only rewrites bundler-managed references; hand-written absolute paths will break when served from a subdirectory.
  - **SSR/server output**: if the project needs a server at runtime, a static `dist/` is not equivalent — tell the user what was and wasn't captured.

## Never

- Never create an empty `dist/` directory — this skill always means a full production build.
- Never permanently edit the user's build config without flagging it first; prefer flags/env vars.
- Never use platform-specific shell commands (`rm -rf`, `grep`, `cp -r`, backslash paths) — use `node -e` one-liners and Claude's file tools so the experience is identical on macOS, Linux, and Windows.
- Never build a nested/unrelated package (e.g. a component-library subfolder) — build the app the user means, and ask if ambiguous.
