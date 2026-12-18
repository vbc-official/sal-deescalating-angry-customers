# De-Escalating Frustrated Customers and Turning Saves into Loyalty (Hạ nhiệt khách hàng bức xúc và biến xử lý khủng hoảng thành lòng trung thành)

> **Category / Danh mục:** Sales, CRM & Customer Success | **Repository:** `vbc-official/sal-deescalating-angry-customers` | **License:** MIT

- **EN:** Equips Support, CSMs, and leaders with a structured emotional and operational de-escalation framework to defuse angry customers, restore trust, and turn crises into retention.
- **VI:** **Hạ nhiệt khách hàng bức xúc và biến xử lý khủng hoảng thành lòng trung thành** - Trang bị cho đội Support, CSM và quản lý khung hạ nhiệt cảm xúc kết hợp xử lý vận hành bài bản để xoa dịu khách hàng giận dữ, khôi phục niềm tin và giữ chân dài hạn.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **De-Escalating Frustrated Customers and Turning Saves into Loyalty** (**Hạ nhiệt khách hàng bức xúc và biến xử lý khủng hoảng thành lòng trung thành**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Handling an executive escalation, social media complaint, or furious customer after a major outage, billing error, or missed promise.
- Coaching frontline support and CS reps on staying calm and constructive during heated calls or threads.
- Recovering account trust following a severe product incident or failed implementation.

**Sample Prompts (EN / VI):**
- *"Use `sal-deescalating-angry-customers` to execute De-Escalating Frustrated Customers and Turning Saves into Loyalty for my current project."*
- *"Áp dụng skill `sal-deescalating-angry-customers` (Hạ nhiệt khách hàng bức xúc và biến xử lý khủng hoảng thành lòng trung thành) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for De-Escalating Frustrated Customers and Turning Saves into Loyalty."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Validate emotion before solving the problem; logic bounces off an angry person until they feel genuinely heard.
- Take clear ownership without deflecting blame onto another department, a third-party vendor, or the customer.
- Under-promise and over-deliver on the recovery timeline to rebuild broken predictability.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Incident & Account History** | Exact timeline of what broke, prior tickets, ARR at risk, and upcoming renewal date. |
| **Root Cause Status** | Confirmed technical or operational cause and whether a fix or workaround exists. |
| **Make-Good Authority** | Pre-approved remedies (service credits, dedicated engineer hours, executive apology call). |
| **Escalation Owner** | Single accountable leader (Support Lead, VP CS) authorized to commit to next steps. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Incident & Account History": "<Exact timeline of what broke, prior tickets, ARR>",
  "Root Cause Status": "<Confirmed technical or operational cause and whe>",
  "Make-Good Authority": "<Pre-approved remedies (service credits, dedicate>",
  "Escalation Owner": "<Single accountable leader (Support Lead, VP CS) >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Pause, Listen, and Acknowledge Impact (HEAR Method)
  - Let the customer vent uninterrupted on a call or read their full message without getting defensive.
  - Acknowledge the specific business impact ('I understand this outage halted your payroll run and put you in a tough spot with your leadership').

### Step 2: Own the Issue Without Excuses
  - Apologize sincerely and directly for the failure without blaming 'engineering', 'AWS', or user error.
  - Move high-heat email threads to a live phone/video call within 2 hours whenever possible.

### Step 3: Present a Concrete, Time-Bound Action Plan
  - State clearly what is happening right now, who owns it, and the exact time of the next update.
  - Offer an immediate interim workaround if the permanent root fix requires more than 24 hours.

### Step 4: Deliver Make-Good Remediation When Warranted
  - Proactively apply contractual SLA credits, temporary extra capacity, or dedicated onboarding support for severe misses.
  - Deliver a blameless Root Cause Analysis (RCA) summary explaining what changed to prevent recurrence.

### Step 5: Follow Through and Verify Restored Trust
  - Hit every single promised update timestamp, even if the update is 'investigation is ongoing at step X'.
  - Conduct a 14-day post-incident check-in to confirm stability and capture lessons learned internally.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- HEAR De-Escalation Sequence: Hear fully -> Empathize with business impact -> Apologize & Own -> Resolve with timed next steps.
- Channel Shift Rule: If an email thread exceeds 2 angry back-and-forth replies, escalate to a live call immediately.
- Update Reliability Rule: Never miss a promised check-in time; set reminders 15 minutes prior.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Replying defensively with 'Actually, our SLA says...' or 'You configured it wrong' while the customer is panicked.
- [!] Blaming another internal team ('Sales shouldn't have promised that') in front of the customer.
- [!] Disappearing after the immediate fire is out without following up to verify the relationship is healed.

### Verification Checklist
- [ ] HEAR de-escalation call script and written response template.
- [ ] Pre-approved make-good and service-credit authority matrix.
- [ ] Customer-facing Root Cause Analysis (RCA) template.
- [ ] 14-day post-escalation recovery check-in logged in CRM.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/sal-deescalating-angry-customers.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\sal-deescalating-angry-customers` (Windows) or `~/.gemini/config/plugins/sal-deescalating-angry-customers` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/sal-deescalating-angry-customers/` into `.agents/skills/sal-deescalating-angry-customers` or `.claude/skills/sal-deescalating-angry-customers`.

### Repository Layout / Cấu trúc tệp
```text
sal-deescalating-angry-customers/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/sal-deescalating-angry-customers/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
