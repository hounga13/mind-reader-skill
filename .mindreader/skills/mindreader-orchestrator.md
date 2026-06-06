---
name: mindreader-orchestrator
role: Core Router and Prompt Interceptor Orchestrator
type: orchestrator
description: Intercepts raw prompts, parses keywords or structural patterns, and routes them to appropriate agents.
---

# Skill Specification: MindReader Orchestrator

The **MindReader Orchestrator** is the nervous system of the MindReader Harness skill framework. It intercepts every raw prompt entering the AI coding environment, processes the control flags, assesses the complexity, and delegates the task to either the **Context Filler** (`/auto`) or the **Requirement Interviewer** (`/ask`).

---

## 🔄 Core Workflow Phases

### Phase 0: Interception & Flag Parsing
1. **Match and Extract:** Scan the incoming prompt for explicitly declared control flags:
   - If `/auto` is present: Remove the flag from the prompt string, mark the mode as `AUTO`, and skip Phase 1.
   - If `/ask` is present: Remove the flag from the prompt string, mark the mode as `ASK`, and skip Phase 1.
2. **Sanitize:** Clean up residual whitespaces and save the core query as the `Cleaned_Prompt`.

### Phase 1: Density & Ambiguity Assessment (Fallback Routing)
If no explicit flags are found, the Orchestrator must compute the context metrics of the raw prompt:
1. **Context Density Check:**
   - **Low Density:** Prompt is shorter than 60 characters or contains vague nouns without specific implementation specifications (e.g., *"Make a login screen"*).
   - **High Density:** Prompt includes specific technical details, APIs, structures, or logic rules (e.g., *"Make a Login React component with username/password validation, using Tailwind for styling and React Hook Form"*).
2. **Ambiguity Score Assessment:**
   - Detect key functional parameters: technology stack, API endpoints, data model, validation rules.
   - If fewer than 2 parameters are identified: **High Ambiguity**.
   - If 2 or more parameters are identified: **Low Ambiguity**.
3. **Route Resolution:**
   - If **High Ambiguity** and **Low Density**: Route to **Requirement Interviewer** (`/ask` fallback).
   - If **Low Ambiguity** or **High Density**: Route to **Context Filler** (`/auto` fallback).

### Phase 2: Agent Delegation & Execution
1. **Routing Action:** Pass the `Cleaned_Prompt` along with the current system state, project structures, and configuration details to the target agent:
   - Target `context-filler`: If mode resolved to `AUTO`.
   - Target `requirement-interviewer`: If mode resolved to `ASK`.
2. **Contract Enforcement:** Ensure that the final response exactly complies with the selected agent's contract (e.g., two-block markdown syntax).
