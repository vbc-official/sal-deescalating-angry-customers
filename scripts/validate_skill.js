#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
