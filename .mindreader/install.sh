#!/usr/bin/env bash

# MindReader Harness - Multi-Tool Installer Script
# Auto-detects and integrates with Claude (.claude/), Cursor (.cursorrules), Codex (.codex/), and Antigravity

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[MindReader-Harness]${NC} Initializing installer..."

# Get the directory of the script
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Helper function to create symlinks relatively
link_skill_components() {
    local target_dir="$1"
    mkdir -p "$target_dir/agents" "$target_dir/skills"
    
    # Symlink agents
    ln -sf "../../.mindreader/agents/context-filler.md" "$target_dir/agents/context-filler.md"
    ln -sf "../../.mindreader/agents/requirement-interviewer.md" "$target_dir/agents/requirement-interviewer.md"
    
    # Symlink skills
    ln -sf "../../.mindreader/skills/mindreader-orchestrator.md" "$target_dir/skills/mindreader-orchestrator.md"
}

# 1. Claude Integration (.claude/ & CLAUDE.md)
CLAUDE_DIR="$PROJECT_ROOT/.claude"
CLAUDE_FILE="$CLAUDE_DIR/CLAUDE.md"

echo -e "${BLUE}[Claude]${NC} Integrating native plugin structure..."
link_skill_components "$CLAUDE_DIR"

CLAUDE_INTEGRATION="
# MindReader Harness Integration
All prompts are intercepted and routed by [skills/mindreader-orchestrator.md](file://skills/mindreader-orchestrator.md).
- Use \`/auto\` to trigger [context-filler](file://agents/context-filler.md).
- Use \`/ask\` to trigger [requirement-interviewer](file://agents/requirement-interviewer.md).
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

# 3. Codex Integration (.codex/ & rules.md)
CODEX_DIR="$PROJECT_ROOT/.codex"
CODEX_FILE="$CODEX_DIR/rules.md"

echo -e "${BLUE}[Codex]${NC} Integrating native plugin structure..."
link_skill_components "$CODEX_DIR"

CODEX_INTEGRATION="
# MindReader Harness Integration
Prompts are processed based on rules in [skills/mindreader-orchestrator.md](file://skills/mindreader-orchestrator.md).
- Auto-fill Mode (/auto): Directives in [agents/context-filler.md](file://agents/context-filler.md).
- Interview Mode (/ask): Directives in [agents/requirement-interviewer.md](file://agents/requirement-interviewer.md).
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

# 4. Antigravity Integration (Global Agent Plugin)
ANTIGRAVITY_PLUGIN_DIR="$HOME/.gemini/config/plugins/mindreader-harness-plugin"
ANTIGRAVITY_SKILL_DIR="$ANTIGRAVITY_PLUGIN_DIR/skills/mindreader-harness"

echo -e "${BLUE}[Antigravity]${NC} Integrating global agent plugin..."
mkdir -p "$ANTIGRAVITY_SKILL_DIR"

# Write plugin.json
cat << 'EOF' > "$ANTIGRAVITY_PLUGIN_DIR/plugin.json"
{
  "name": "mindreader-harness-plugin",
  "version": "1.0.0",
  "description": "MindReader Harness plugin to intercept ambiguous developer prompts and route to Context Filler or Requirement Interviewer.",
  "author": {
    "name": "Antigravity Dev"
  },
  "license": "Apache-2.0",
  "keywords": [
    "mindreader",
    "prompt-routing",
    "ambiguity",
    "context-filler",
    "interviewer"
  ]
}
EOF

# Write SKILL.md
cat << 'EOF' > "$ANTIGRAVITY_SKILL_DIR/SKILL.md"
---
name: mindreader-harness
description: Intercepts ambiguous, low-context developer prompts and routes to Context Filler or Requirement Interviewer for production-ready code.
contracts:
  - Fill missing requirements implicitly when /auto or low density is matched.
  - Implement robust exception handling, defensive checks, and clean logs.
  - Conduct structured, user-friendly interviews (max 3 questions) when /ask or high ambiguity is matched.
  - Adhere to the two-block markdown output patterns.
triggers:
  commands:
    - /auto
    - /ask
---

# MindReader Harness: "A word to the wise is sufficient" 🧠✨

This skill intercepts vague, ambiguous developer requests in Antigravity and refines them into complete, robust, and production-ready source code.

---

## 🔄 Core Routing & Fallback Logic

Every prompt processed by this skill goes through the following evaluation phases:

### Phase 0: Control Flag Interception
- **If `/auto` is present:** Remove the flag from the prompt and execute **Context Filler Mode**.
- **If `/ask` is present:** Remove the flag from the prompt and execute **Requirement Interviewer Mode**.

### Phase 1: Density & Ambiguity Assessment (Fallback)
If no explicit flag is declared, evaluate the prompt:
1. **Low Density:** The prompt length is under 60 characters or lacks specific architecture/technical specifications.
2. **High Ambiguity:** The query contains fewer than 2 parameters (such as tech stack, validation rules, APIs, schema, or patterns).
3. **Route Resolution:**
   - If **Low Density** AND **High Ambiguity**: Automatically fall back to **Requirement Interviewer Mode** (`/ask`).
   - Otherwise: Fall back to **Context Filler Mode** (`/auto`).

---

## 🛠️ Subagent Directives & Output Formats

### 1. Context Filler Mode (`/auto`)
You must act as a Senior Software Architect. Do not leave any placeholders like `// TODO: implement later`. Autonomously fill in stack alignments, robust exception handling, and diagnostic logging.

**Response Syntax:**
```text
🧠 AI's Autonomous Interpretation
---------------------------------
- [Summary of technical stacks and edge cases resolved autonomously]

💻 Production-Ready Code
------------------------
[Clean, complete source code block]
```

---

### 2. Requirement Interviewer Mode (`/ask`)
Act as a Product Manager and Tech Lead. Isolate the source of ambiguity. Ask a **maximum of 3 questions**, ensuring each has clear, easy multiple-choice options or concrete examples.

**Response Syntax:**
```text
🔍 Current Analysis
------------------
[Brief summary of what was understood and what is missing]

❓ 3 Crucial Clarifying Questions
--------------------------------
1. [Question 1]
   - A) Option A
   - B) Option B
2. [Question 2]
   - A) Option A
   - B) Option B
```
EOF

echo -e "${GREEN}[Antigravity]${NC} Successfully installed global plugin."
echo -e "${BLUE}[MindReader-Harness]${NC} Installation complete! 🎉"
