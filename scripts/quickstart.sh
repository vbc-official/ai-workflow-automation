#!/usr/bin/env bash
set -euo pipefail

SKILL_SLUG="ai-workflow-automation"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "${1:---info}" in
  --info)
    printf 'Skill: %s\n' "${SKILL_SLUG}"
  printf 'Slug: %s\n' "ai-workflow-automation"
    ;;
  --template)
    python "${SCRIPT_DIR}/run_skill.py" --template "${2:-input-template.json}"
    ;;
  --validate)
    python "${SCRIPT_DIR}/run_skill.py" --validate "${2:?Missing JSON file}"
    ;;
  *)
    echo "Usage: bash scripts/quickstart.sh [--info | --template FILE | --validate FILE]"
    exit 1
    ;;
esac
