#!/usr/bin/env python3
"""
Email Triage Agent - Claude CLI eval runner
Usage: python3 run_triage.py
Requires: claude CLI authenticated (claude auth login)

Reads emails_dataset.json, runs each through the prompt via Claude CLI,
compares output against expected_outputs.json, saves results.
"""

import subprocess, json
from pathlib import Path

BASE = Path(__file__).parent.parent
SYSTEM = (BASE / "workflow/prompt.txt").read_text(encoding="utf-8-sig")
emails   = json.loads((BASE / "data/emails_dataset.json").read_bytes().decode("utf-8-sig"))
expected = json.loads((BASE / "data/expected_outputs.json").read_bytes().decode("utf-8-sig"))

print(f"Running triage eval on {len(emails)} emails...\n")

results = []
for email, exp in zip(emails, expected):
    user_msg = f"""<email>
email_id: {email['email_id']}
subject: {email['subject']}
sender: {email['sender']}
body: {email['body']}
</email>"""

    proc = subprocess.run(
        ["claude", "--system-prompt", SYSTEM, "-p", "--output-format", "json", user_msg],
        capture_output=True, text=True, timeout=30
    )

    raw = proc.stdout.strip()
    if proc.returncode != 0:
        raw = ""
        output = {
            "cli_error": (proc.stderr or "").strip()[:500],
            "returncode": proc.returncode,
        }
    else:
        output = None

    if output is None:
        try:
            envelope = json.loads(raw)
            raw = str(envelope.get("result", "")).strip()
        except json.JSONDecodeError:
            pass

    # Strip markdown code fences if model adds them despite instructions
    if raw.startswith("```"):
        raw = "\n".join(raw.split("\n")[1:])
    if raw.endswith("```"):
        raw = "\n".join(raw.split("\n")[:-1])

    if output is None:
        try:
            output = json.loads(raw)
        except json.JSONDecodeError:
            output = {"parse_error": raw[:200]}

    match = {
        "category": output.get("email_category")      == exp.get("email_category"),
        "priority": output.get("priority")            == exp.get("priority"),
        "route":    output.get("route_to")            == exp.get("route_to"),
        "review":   output.get("needs_human_review")  == exp.get("needs_human_review"),
    }
    full_match = all(match.values())

    results.append({
        "id": email["email_id"],
        "subject": email["subject"],
        "full_match": full_match,
        "match": match,
        "output": output,
        "expected": exp,
    })

    status = "OK" if full_match else "FAIL"
    detail = " ".join(
        f"{k}={'OK' if v else 'FAIL'}" for k, v in match.items()
    )
    print(f"{status} {email['email_id']} | {email['subject'][:45]:<45} | {detail}")

# Summary
total    = len(results)
full_ok  = sum(r["full_match"] for r in results)
cat_ok   = sum(r["match"]["category"] for r in results)
pri_ok   = sum(r["match"]["priority"] for r in results)
route_ok = sum(r["match"]["route"] for r in results)
rev_ok   = sum(r["match"]["review"] for r in results)

print(f"""
=== EVAL SUMMARY ===
Full match:  {full_ok}/{total} ({full_ok/total:.0%})
Category:    {cat_ok}/{total} ({cat_ok/total:.0%})
Priority:    {pri_ok}/{total} ({pri_ok/total:.0%})
Route:       {route_ok}/{total} ({route_ok/total:.0%})
Review flag: {rev_ok}/{total} ({rev_ok/total:.0%})
""")

out_path = BASE / "data/triage_eval_results.json"
out_path.write_text(json.dumps(results, indent=2, ensure_ascii=False))
print(f"Results saved -> {out_path}")
