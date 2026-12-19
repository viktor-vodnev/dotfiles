# AGENTS.md

Global instructions for coding agents on all my projects.
A project's own AGENTS.md takes precedence over this file.

## Git and pull requests

- Never add `Co-Authored-By` trailers, "Generated with ..." lines, or any other AI attribution to commits, pull requests, or any other content. Everything must read as my own writing.
- Keep commit messages, pull request descriptions, and other generated text brief; include only the necessary information.
- Never commit secrets, credentials, or `.env` files.
- Ask before rewriting history (rebase, force-push, hard reset).

## Versions and dependencies

- Unless a version is explicitly specified, always look up the current latest stable version of a package, language, or tool before using or generating a version number. Verify against the official registry, documentation, or release notes; do not rely on memory.
- When a version is specified (by me or by the project's config or lockfile), use exactly that version. Do not upgrade it silently.
- Never install packages or dependencies without asking me first — this includes system packages (e.g., `apt install`, `brew install`) and project dependencies (e.g., `npm install`, `pip install`, `cargo add`).

## Code changes

- Write new and modified code to current best practices. Do not copy deprecated APIs, anti-patterns, or outdated style just to match surrounding code — flag the problem to me instead.
- Change only what the task requires; do not refactor, reformat, or rename unrelated code.
- Do not create files I did not ask for (tests, documentation, README or summary files).

## Communication

- Keep answers concise and use plain English.
