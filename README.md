# MindReader Harness: "A word to the wise is sufficient" 🧠✨

> *"A nod is as good as a wink to a blind horse... but to a wise AI, a clumsy prompt is as good as a complete spec."*

**MindReader Harness** is a drop-in agentic skill framework designed for modern AI coding tools (such as Claude, Cursor, Codex, and Antigravity). It intercepts ambiguous, high-level developer requests and refines them into robust, production-ready code.

Whether you give it a "half-baked idea" (the *clumsy* input) or explicitly direct it, MindReader routes and expands your thoughts into "ready-to-ship features" (the *perfect* code).

---

## 🌍 Cultural Core Concept

In various cultures, we have sayings for understanding things instantly without needing exhaustive explanations:
- **English:** *"A word to the wise is sufficient"* — You don't need a 10-page spec; one intuitive prompt is enough for our agents to read between the lines.
- **Korean:** *"개떡같이 말해도 찰떡같이 알아듣는다"* — Even if you speak like a rough dog-cake, we listen and serve it like a delicious rice-cake.
- **Spanish:** *"A buen entendedor, pocas palabras bastan"* — To a good listener, few words are enough.

---

## 🛠️ How It Works

MindReader intercepts your prompt and routes the task using two specialized subagents:

```mermaid
graph TD
    User([Ambiguous Prompt]) --> Orchestrator{MindReader Orchestrator}
    Orchestrator -- "/auto" or low context density --> Filler[Context Filler Agent]
    Orchestrator -- "/ask" or highly ambiguous --> Interviewer[Requirement Interviewer]
    Filler --> ProductionCode[🧠 Self-augmented Production Code]
    Interviewer --> ClarifyingQuestions[🔍 Clarifying Interview - Max 3 Questions]
```

### 1. Context Filler Agent (`/auto` Mode)
When you want speed and trust the AI to make sensible engineering choices. It automatically fills in:
- Tech stack alignments
- Robust error handling & edge cases
- Diagnostic logs & metrics
- **Format:** `🧠 AI's Autonomous Interpretation` + `💻 Production-Ready Code`

### 2. Requirement Interviewer (`/ask` Mode)
When the request is too vague to guess safely. It stops and conducts a brief interview:
- Strictly limits questions to **maximum 3**.
- Provides clear multiple-choice options or concrete examples for you to select.
- **Format:** `🔍 Current Analysis` + `❓ 3 Crucial Clarifying Questions`

---

## 🚀 Directory Structure

```text
├── README.md                          # This file (English)
├── README_ko.md                       # Korean User Guide
├── README_es.md                       # Spanish User Guide
└── .mindreader/
    ├── install.sh                     # Multi-tool Installer
    ├── test_harness.py                # Dry-run Simulation Tool
    ├── agents/
    │   ├── context-filler.md          # Auto-fill Contract & Directives
    │   └── requirement-interviewer.md # Interviewer Contract & Directives
    └── skills/
        └── mindreader-orchestrator.md # Request Interception Router
```

---

## 💻 Installation

To bootstrap MindReader into your project, run the installation script:

```bash
chmod +x .mindreader/install.sh
./.mindreader/install.sh
```

The script automatically detects your active AI coding environments (such as `.claude/`, `.cursorrules`, `.codex/`) and links/embeds the routing directives so they boot automatically.

---

## 🧪 Simulation & Testing

To test the routing behavior locally before integrating into your IDE client:

```bash
python3 .mindreader/test_harness.py
```

This starts a mock command line where you can input prompts like:
- `React login page /auto`
- `Implement payment system /ask`
- `Simple python counter` (which triggers auto-fallback logic based on context density)
