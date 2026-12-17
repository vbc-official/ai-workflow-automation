#!/usr/bin/env python3
"""Python CLI runner for ai-workflow-automation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "slug": "ai-workflow-automation",
  "title": "AI Workflow Automation - Automate repetitive business workflows end-to-end | Tự động hóa các bước lặp lại trong công việc",
  "description": "Automate repetitive business workflows end-to-end. Tự động hóa các bước lặp lại trong công việc. Target: Businesses / Doanh nghiệp mọi quy mô.",
  "prompts": [
    "Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót",
    "Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (Automation ROI Scoring)",
    "Cần bản thiết kế kỹ thuật chi tiết theo mô hình Trigger - Condition - Action để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script"
  ],
  "requiredFields": [
    "goal",
    "context",
    "audience",
    "outputFormat"
  ]
}""")


def build_template() -> Dict[str, str]:
    return {field: "" for field in SKILL_SPEC["requiredFields"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    missing: List[str] = []
    present: List[str] = []
    for field in SKILL_SPEC["requiredFields"]:
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    return {"slug": SKILL_SPEC["slug"], "ready": len(missing) == 0, "present": present, "missing": missing}


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    args = parser.parse_args()
    if args.template:
        Path(args.template).write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        return 0
    if args.validate:
        report = validate_payload(json.loads(Path(args.validate).read_text(encoding="utf-8")))
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    print(json.dumps({"slug": SKILL_SPEC["slug"], "title": SKILL_SPEC["title"], "fields": SKILL_SPEC["requiredFields"]}, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
