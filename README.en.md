# Browser Check — web flow verification from snapshots

Verifies a user flow against local HTML snapshots: text, selector, missing element, form fields.

## What it does

Describes a flow in a JSON file and checks it against local HTML snapshots — no network, no
browser. Each step carries a page, expected text, a selector, an absent element, form field
values or a page title.

Return codes: `0` — every step passed, `1` — a step failed, `2` — bad input.

## Install

```bash
npm install -g browser-check-spru
```

Or via the skills CLI:

```bash
npx -y skills@latest add Stason1985/browser-check -g -y
```

## Usage

```bash
python3 skills/browser-check/scripts/browser_check.py flow.json
python3 skills/browser-check/scripts/browser_check.py flow.json --json
python3 skills/browser-check/scripts/browser_check.py --demo
```

## Offline by design

Standard library only, no API keys, no network calls, no telemetry. Python 3.12+.

## MCP

The package ships an MCP manifest for `io.github.Stason1985/browser-check`. Mounting it in the agent registry is a separate, explicitly approved step.

## Licence

MIT. Original work, written from scratch.
