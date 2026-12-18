#!/usr/bin/env python3
"""Python runner and input validator for sal-deescalating-angry-customers."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "370",
  "slug": "sal-deescalating-angry-customers",
  "title": "De-Escalating Frustrated Customers and Turning Saves into Loyalty",
  "description": "Equips Support, CSMs, and leaders with a structured emotional and operational de-escalation framework to defuse angry customers, restore trust, and turn crises into retention.",
  "category": "Sales, CRM & Customer Success",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Incident & Account History",
      "detail": "Exact timeline of what broke, prior tickets, ARR at risk, and upcoming renewal date."
    },
    {
      "field": "Root Cause Status",
      "detail": "Confirmed technical or operational cause and whether a fix or workaround exists."
    },
    {
      "field": "Make-Good Authority",
      "detail": "Pre-approved remedies (service credits, dedicated engineer hours, executive apology call)."
    },
    {
      "field": "Escalation Owner",
      "detail": "Single accountable leader (Support Lead, VP CS) authorized to commit to next steps."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Pause, Listen, and Acknowledge Impact (HEAR Method)",
      "actions": [
        "Let the customer vent uninterrupted on a call or read their full message without getting defensive.",
        "Acknowledge the specific business impact ('I understand this outage halted your payroll run and put you in a tough spot with your leadership')."
      ]
    },
    {
      "stepTitle": "Own the Issue Without Excuses",
      "actions": [
        "Apologize sincerely and directly for the failure without blaming 'engineering', 'AWS', or user error.",
        "Move high-heat email threads to a live phone/video call within 2 hours whenever possible."
      ]
    },
    {
      "stepTitle": "Present a Concrete, Time-Bound Action Plan",
      "actions": [
        "State clearly what is happening right now, who owns it, and the exact time of the next update.",
        "Offer an immediate interim workaround if the permanent root fix requires more than 24 hours."
      ]
    },
    {
      "stepTitle": "Deliver Make-Good Remediation When Warranted",
      "actions": [
        "Proactively apply contractual SLA credits, temporary extra capacity, or dedicated onboarding support for severe misses.",
        "Deliver a blameless Root Cause Analysis (RCA) summary explaining what changed to prevent recurrence."
      ]
    },
    {
      "stepTitle": "Follow Through and Verify Restored Trust",
      "actions": [
        "Hit every single promised update timestamp, even if the update is 'investigation is ongoing at step X'.",
        "Conduct a 14-day post-incident check-in to confirm stability and capture lessons learned internally."
      ]
    }
  ],
  "rules": [
    "HEAR De-Escalation Sequence: Hear fully -> Empathize with business impact -> Apologize & Own -> Resolve with timed next steps.",
    "Channel Shift Rule: If an email thread exceeds 2 angry back-and-forth replies, escalate to a live call immediately.",
    "Update Reliability Rule: Never miss a promised check-in time; set reminders 15 minutes prior."
  ],
  "pitfalls": [
    "Replying defensively with 'Actually, our SLA says...' or 'You configured it wrong' while the customer is panicked.",
    "Blaming another internal team ('Sales shouldn't have promised that') in front of the customer.",
    "Disappearing after the immediate fire is out without following up to verify the relationship is healed."
  ],
  "checklist": [
    "HEAR de-escalation call script and written response template.",
    "Pre-approved make-good and service-credit authority matrix.",
    "Customer-facing Root Cause Analysis (RCA) template.",
    "14-day post-escalation recovery check-in logged in CRM."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
