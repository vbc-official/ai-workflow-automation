# AI Workflow Automation

> **EN:** Automate repetitive business workflows end-to-end | **VI:** Tự động hóa các bước lặp lại trong công việc
> **Target Users / Đối tượng:** Businesses / Doanh nghiệp mọi quy mô | **Group:** Có thể thu phí | **Categories:** `New Skills, Automation`

Automate repetitive business workflows end-to-end. Tự động hóa các bước lặp lại trong công việc.

---

## When to Use / Khi nào sử dụng

- Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót.
- Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (**Automation ROI Scoring**).
- Cần bản thiết kế kỹ thuật chi tiết theo mô hình **Trigger - Condition - Action** để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script.
- Cần bổ sung cơ chế bảo vệ cho workflow hiện có: chống chạy trùng (**Idempotency**), xử lý lỗi/Dead-Letter Alert và bước duyệt của con người (**Human-in-the-Loop**).
- Cần chuyển đổi quy trình xử lý chứng từ, email, PDF hoặc form khách hàng sang trích xuất dữ liệu có cấu trúc bằng AI có kiểm soát chất lượng.

## Workflow / Quy trình thực hiện

1. Process Mining & Chấm điểm ROI nút thắt (Bottleneck Scoring)
2. Thiết kế kiến trúc Trigger - Condition - Action (To-Be)
3. Thiết kế độ tin cậy (Idempotency, Error Handling & DLQ)
4. Cài đặt cổng duyệt Human-in-the-Loop (HITL)
5. Kế hoạch triển khai & Đo lường hiệu quả

## Inside This Skill / Tài liệu bên trong

- [skills/ai-workflow-automation/SKILL.md](./skills/ai-workflow-automation/SKILL.md) - Operating manual, Smart Defaults, output blueprint, and validation checklist.
- [skills/ai-workflow-automation/references/templates.md](./skills/ai-workflow-automation/references/templates.md) - Copy-ready English & Vietnamese templates and worked examples.

---

## Installation / Cài đặt

```bash
git clone https://github.com/vbc-official/ai-workflow-automation.git
```

### Antigravity (Plugin)
Copy `ai-workflow-automation/` into your plugins directory / Chép thư mục `ai-workflow-automation/` vào:
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\ai-workflow-automation\`
- **macOS / Linux:** `~/.gemini/config/plugins/ai-workflow-automation/`

### Antigravity / Gemini CLI / Claude Code / Codex / Cursor (Standalone Skill)
Copy `skills/ai-workflow-automation/` into `~/.gemini/config/skills/`, `~/.claude/skills/`, or `.agents/skills/` in your project.

---

## Core Capabilities & Functional Overview / Chức năng Cốt lõi

1. **Structured AI Execution:** Loads the full operating manual in `skills/ai-workflow-automation/SKILL.md` and bilingual templates in `skills/ai-workflow-automation/references/templates.md`.
2. **Input Schema Validation:** Validates required context fields (`goal`, `context`, `audience`, `outputFormat`) before execution.
3. **5-Language CLI Tooling (`scripts/`):** Ships ready-to-run utilities in **Python, TypeScript, JavaScript, Shell, and PowerShell**.

### Sample Prompts / Câu lệnh mẫu
- *"Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót"*
- *"Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (Automation ROI Scoring)"*
- *"Cần bản thiết kế kỹ thuật chi tiết theo mô hình Trigger - Condition - Action để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script"*

## Multi-Language CLI Runners (`scripts/`)

| Language | File | Sample Commands |
| :--- | :--- | :--- |
| **Python** | `scripts/run_skill.py` | `python scripts/run_skill.py --template input.json` / `--validate input.json` |
| **TypeScript** | `scripts/skill_runner.ts` | `node scripts/skill_runner.ts --validate input.json` |
| **JavaScript** | `scripts/validate_skill.js` | `node scripts/validate_skill.js --template input.json` |
| **Shell (Bash)** | `scripts/quickstart.sh` | `bash scripts/quickstart.sh --info` |
| **PowerShell** | `scripts/Invoke-Skill.ps1` | `pwsh -File scripts/Invoke-Skill.ps1 -Mode Info` |

---

## License / Giấy phép

Released under the **[MIT License](./LICENSE)** - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
Published by [Vietnam Enterprise Community Development Co., Ltd. (VBC)](https://github.com/vbc-official).
