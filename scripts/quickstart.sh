#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="370"
SKILL_SLUG="sal-deescalating-angry-customers"
REPO_URL="https://github.com/vbc-official/sal-deescalating-angry-customers.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Incident & Account History" "Exact timeline of what broke, prior tickets, ARR at risk, and upcoming renewal date."
  printf '  - %s: %s\n' "Root Cause Status" "Confirmed technical or operational cause and whether a fix or workaround exists."
  printf '  - %s: %s\n' "Make-Good Authority" "Pre-approved remedies (service credits, dedicated engineer hours, executive apology call)."
  printf '  - %s: %s\n' "Escalation Owner" "Single accountable leader (Support Lead, VP CS) authorized to commit to next steps."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] HEAR de-escalation call script and written response template."
  printf '%s\n' "2. [ ] Pre-approved make-good and service-credit authority matrix."
  printf '%s\n' "3. [ ] Customer-facing Root Cause Analysis (RCA) template."
  printf '%s\n' "4. [ ] 14-day post-escalation recovery check-in logged in CRM."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
