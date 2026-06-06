#!/usr/bin/env python3
import sys

# MindReader Harness - Simulation Test Harness
# Simulates the Orchestrator, Context Filler, and Requirement Interviewer agents locally.

def analyze_prompt(prompt):
    raw_prompt = prompt.strip()
    mode = None
    cleaned_prompt = raw_prompt

    # Phase 0: Interception & Flag Parsing
    if "/auto" in raw_prompt:
        mode = "AUTO"
        cleaned_prompt = raw_prompt.replace("/auto", "").strip()
    elif "/ask" in raw_prompt:
        mode = "ASK"
        cleaned_prompt = raw_prompt.replace("/ask", "").strip()
    else:
        # Phase 1: Density & Ambiguity Assessment (Fallback Routing)
        # Low Density definition: prompt length < 60 characters
        density = "HIGH" if len(raw_prompt) >= 60 else "LOW"
        
        # Ambiguity check: Count known tech stack words/parameters (simple heuristic)
        tech_keywords = ["react", "vue", "python", "javascript", "tailwind", "postgres", "sqlite", "node", "css", "html", "fastapi", "django"]
        detected_techs = [word for word in tech_keywords if word in raw_prompt.lower()]
        
        # High Ambiguity if fewer than 2 parameters identified
        ambiguity = "HIGH" if len(detected_techs) < 2 else "LOW"
        
        if density == "LOW" and ambiguity == "HIGH":
            mode = "ASK (Fallback)"
        else:
            mode = "AUTO (Fallback)"

    return mode, cleaned_prompt

def simulate_context_filler(cleaned_prompt):
    print("\n" + "="*50)
    print("🤖 Routing to: [Context Filler Agent (/auto)]")
    print("="*50)
    print("\n🧠 AI's Autonomous Interpretation")
    print("---------------------------------")
    print(f"- Detected ambiguous query: '{cleaned_prompt}'")
    print("- Filled Stack: Selected Python (fast, light) or modern web standard HTML/JS.")
    print("- Handled Edge Cases: Input validation, empty/null checks, and default logging.")
    print("- Error Boundary: Wrapped main routine in try-except/try-catch structures.")
    print("\n💻 Production-Ready Code")
    print("------------------------")
    print("```python")
    print("import logging")
    print("\nlogging.basicConfig(level=logging.INFO)")
    print("\ndef process_request(data):")
    print("    # Defensive input validation")
    print("    if not data:")
    print("        logging.warning(\"Empty request data received.\")")
    print("        return {\"success\": False, \"error\": \"Invalid input\"}")
    print("    ")
    print("    try:")
    print(f"        logging.info(f\"Successfully processed: {data} for request '{cleaned_prompt}'\")")
    print("        return {\"success\": True, \"payload\": f\"Processed: {data}\"}")
    print("    except Exception as e:")
    print("        logging.error(f\"Unexpected error occurred: {e}\")")
    print("        return {\"success\": False, \"error\": str(e)}")
    print("```")
    print("="*50 + "\n")

def simulate_interviewer(cleaned_prompt):
    print("\n" + "="*50)
    print("🤖 Routing to: [Requirement Interviewer Agent (/ask)]")
    print("="*50)
    print("\n🔍 Current Analysis")
    print("------------------")
    print(f"Your request '{cleaned_prompt}' is too vague to safely implement production-ready code.")
    print("We need to clarify the core architectural parameters to build your features correctly.")
    print("\n❓ 3 Crucial Clarifying Questions")
    print("--------------------------------")
    print("1. Which technology stack/framework would you prefer for this?")
    print("   - A) React / TypeScript (Frontend Web)")
    print("   - B) Vanilla HTML / JavaScript (Lightweight)")
    print("   - C) Python / FastAPI (Backend API)")
    print("2. How should we handle data persistence?")
    print("   - A) LocalStorage / Memory (Ephemeral/Client-side)")
    print("   - B) SQLite / PostgreSQL (Relational Database)")
    print("   - C) No database needed")
    print("3. Do you require mock data or external API integration?")
    print("   - A) Yes, include complete mock/stub data")
    print("   - B) No, just provide the structure/skeleton")
    print("\n💡 Tip: You can reply with '1-A, 2-C, 3-B' to proceed instantly.")
    print("="*50 + "\n")

def run_test_suite():
    print("==================================================")
    print("🧪 Running MindReader Harness Test Suite")
    print("==================================================")
    
    test_cases = [
        ("React login page /auto", "AUTO"),
        ("Implement payment system /ask", "ASK"),
        ("make a counter", "ASK (Fallback)"),
        ("Make a counter in python with logging and fastapi", "AUTO (Fallback)")
    ]
    
    success = True
    for idx, (prompt, expected_mode) in enumerate(test_cases, 1):
        mode, cleaned = analyze_prompt(prompt)
        print(f"Test Case {idx}: '{prompt}'")
        print(f"  - Cleaned: '{cleaned}'")
        print(f"  - Resolved Mode: {mode} (Expected: {expected_mode})")
        if expected_mode in mode:
            print("  ✅ PASS")
        else:
            print("  ❌ FAIL")
            success = False
    
    print("==================================================")
    return success

def interactive_loop():
    print("==================================================")
    print("🧠 Welcome to the MindReader Harness Emulator CLI")
    print("==================================================")
    print("Type your prompt to see the routing and output structure.")
    print("Type 'exit' or 'quit' to end, 'suite' to run automated tests.\n")
    
    while True:
        try:
            user_input = input("Prompt> ")
            if user_input.strip().lower() in ['exit', 'quit']:
                break
            if user_input.strip().lower() == 'suite':
                run_test_suite()
                continue
            
            if not user_input.strip():
                continue
                
            mode, cleaned = analyze_prompt(user_input)
            print(f"\n[Orchestrator] Mode: {mode} | Cleaned Prompt: '{cleaned}'")
            
            if "AUTO" in mode:
                simulate_context_filler(cleaned)
            else:
                simulate_interviewer(cleaned)
                
        except KeyboardInterrupt:
            print("\nExiting...")
            break

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--suite":
        sys.exit(0 if run_test_suite() else 1)
    interactive_loop()
