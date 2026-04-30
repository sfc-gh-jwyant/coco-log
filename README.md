# coco-log

Print a [Cortex Code](https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code) conversation session as an ASCII timeline in your terminal.

```
════════════════════════════════════════════════════════════════
Session 96c2b935  ·  30 turns  ·  38 tool calls
════════════════════════════════════════════════════════════════

 ▶ #1 · 14:32 · "Can we build a python script that visualizes the session?"
    │
    ↓ [bash] bash: List conversation files
          › ls ~/.snowflake/cortex/conversations
    ↓ [read] read: 96c2b935.history.jsonl
          › /Users/you/.snowflake/cortex/conversations/96c2b935.history.jsonl
    ↓ [writ] write: visualize_session.py
          › /Users/you/code/temp/visualize_session.py
          └─ ✦ visualize_session.py

   · #2 · 14:33 · agent step
    │
    ↓ [bash] bash: Run the script
          › uv run visualize_session.py --last 5
```

User prompts appear **bold** with a `▶` prefix. Autonomous agent steps are dimmed. Each tool call shows a description line and a `›` detail line with the actual SQL, command, or file path.

## Requirements

- Python 3.11+
- [`uv`](https://docs.astral.sh/uv/) (the shebang uses `uv run --script`)
- Cortex Code sessions in `~/.snowflake/cortex/conversations/`

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/sfc-gh-jwyant/coco-log/main/install.sh | bash
```

## Usage

```bash
coco-log                          # latest session
coco-log --list                   # list all sessions
coco-log --session 96c2b935       # session by UUID prefix or full path
coco-log --last 20                # last 20 turns only
coco-log --output session.txt     # write to file (color stripped)
coco-log --no-color               # force plain text to stdout
```

## Tool type tags

| Tag    | Covers                          |
|--------|---------------------------------|
| `sql ` | SELECT / SHOW / DESCRIBE        |
| `DDL ` | CREATE / INSERT / ALTER / DROP  |
| `bash` | bash commands                   |
| `read` | read / grep / glob              |
| `edit` | file edits                      |
| `writ` | file writes                     |
| `skil` | skill invocations               |
| `plan` | enter / exit plan mode          |
| `tool` | everything else                 |
