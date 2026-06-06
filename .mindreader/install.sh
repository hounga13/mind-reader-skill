#!/usr/bin/env bash

# MindReader Harness - Multi-Tool Installer Script
# Auto-detects and integrates with Claude (.claude/CLAUDE.md), Cursor (.cursorrules), and Codex (.codex/)

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[MindReader-Harness]${NC} Initializing installer..."

# Get the directory of the script
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# 1. Claude Integration (.claude/CLAUDE.md)
CLAUDE_DIR="$PROJECT_ROOT/.claude"
CLAUDE_FILE="$CLAUDE_DIR/CLAUDE.md"
mkdir -p "$CLAUDE_DIR"

CLAUDE_INTEGRATION="
# MindReader Harness Integration
All prompts are intercepted and routed by [.mindreader/skills/mindreader-orchestrator.md](file://../.mindreader/skills/mindreader-orchestrator.md).
- Use \`/auto\` to trigger [context-filler](file://../.mindreader/agents/context-filler.md).
- Use \`/ask\` to trigger [requirement-interviewer](file://../.mindreader/agents/requirement-interviewer.md).
"

if [ -f "$CLAUDE_FILE" ]; then
    if grep -q "MindReader Harness" "$CLAUDE_FILE"; then
        echo -e "${GREEN}[Claude]${NC} Already integrated in $CLAUDE_FILE."
    else
        echo -e "$CLAUDE_INTEGRATION" >> "$CLAUDE_FILE"
        echo -e "${GREEN}[Claude]${NC} Integrated into existing $CLAUDE_FILE."
    fi
else
    echo -e "# Claude System Instructions\n$CLAUDE_INTEGRATION" > "$CLAUDE_FILE"
    echo -e "${GREEN}[Claude]${NC} Created and integrated $CLAUDE_FILE."
fi

# 2. Cursor Integration (.cursorrules)
CURSOR_FILE="$PROJECT_ROOT/.cursorrules"
CURSOR_INTEGRATION="
# MindReader Harness Integration
This workspace uses the MindReader Harness framework to auto-fill or interview for requirements.
- Routing Logic: Refer to [.mindreader/skills/mindreader-orchestrator.md](file://.mindreader/skills/mindreader-orchestrator.md).
- /auto Mode: Managed by [.mindreader/agents/context-filler.md](file://.mindreader/agents/context-filler.md).
- /ask Mode: Managed by [.mindreader/agents/requirement-interviewer.md](file://.mindreader/agents/requirement-interviewer.md).
"

if [ -f "$CURSOR_FILE" ]; then
    if grep -q "MindReader Harness" "$CURSOR_FILE"; then
        echo -e "${GREEN}[Cursor]${NC} Already integrated in $CURSOR_FILE."
    else
        echo -e "$CURSOR_INTEGRATION" >> "$CURSOR_FILE"
        echo -e "${GREEN}[Cursor]${NC} Integrated into existing $CURSOR_FILE."
    fi
else
    echo -e "$CURSOR_INTEGRATION" > "$CURSOR_FILE"
    echo -e "${GREEN}[Cursor]${NC} Created and integrated $CURSOR_FILE."
fi

# 3. Codex Integration (.codex/rules.md)
CODEX_DIR="$PROJECT_ROOT/.codex"
CODEX_FILE="$CODEX_DIR/rules.md"
mkdir -p "$CODEX_DIR"

CODEX_INTEGRATION="
# MindReader Harness Integration
Prompts are processed based on rules in [.mindreader/skills/mindreader-orchestrator.md](file://../.mindreader/skills/mindreader-orchestrator.md).
- Auto-fill Mode (/auto): Directives in [.mindreader/agents/context-filler.md](file://../.mindreader/agents/context-filler.md).
- Interview Mode (/ask): Directives in [.mindreader/agents/requirement-interviewer.md](file://../.mindreader/agents/requirement-interviewer.md).
"

if [ -f "$CODEX_FILE" ]; then
    if grep -q "MindReader Harness" "$CODEX_FILE"; then
        echo -e "${GREEN}[Codex]${NC} Already integrated in $CODEX_FILE."
    else
        echo -e "$CODEX_INTEGRATION" >> "$CODEX_FILE"
        echo -e "${GREEN}[Codex]${NC} Integrated into existing $CODEX_FILE."
    fi
else
    echo -e "# Codex Workspace Rules\n$CODEX_INTEGRATION" > "$CODEX_FILE"
    echo -e "${GREEN}[Codex]${NC} Created and integrated $CODEX_FILE."
fi

echo -e "${BLUE}[MindReader-Harness]${NC} Installation complete! 🎉"
