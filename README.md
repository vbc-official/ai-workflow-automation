# AI Workflow Automation

> **Tự động hóa các bước lặp lại trong công việc.** - Dành cho **Doanh nghiệp mọi quy mô** | Phân nhóm: **Có thể thu phí** | Danh mục: `New Skills, Automation`

Tự động hóa các bước lặp lại trong công việc.

---

## Khi nào sử dụng (When to Use)

- Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót.
- Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (**Automation ROI Scoring**).
- Cần bản thiết kế kỹ thuật chi tiết theo mô hình **Trigger - Condition - Action** để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script.
- Cần bổ sung cơ chế bảo vệ cho workflow hiện có: chống chạy trùng (**Idempotency**), xử lý lỗi/Dead-Letter Alert và bước duyệt của con người (**Human-in-the-Loop**).
- Cần chuyển đổi quy trình xử lý chứng từ, email, PDF hoặc form khách hàng sang trích xuất dữ liệu có cấu trúc bằng AI có kiểm soát chất lượng.

## Quy trình thực hiện (Workflow)

1. Process Mining & Chấm điểm ROI nút thắt (Bottleneck Scoring)
2. Thiết kế kiến trúc Trigger - Condition - Action (To-Be)
3. Thiết kế độ tin cậy (Idempotency, Error Handling & DLQ)
4. Cài đặt cổng duyệt Human-in-the-Loop (HITL)
5. Kế hoạch triển khai & Đo lường hiệu quả

## Tài liệu bên trong

- [skills/ai-workflow-automation/SKILL.md](./skills/ai-workflow-automation/SKILL.md) - Hướng dẫn vận hành, Smart Defaults, cấu trúc đầu ra và Checklist kiểm chứng.
- [skills/ai-workflow-automation/references/templates.md](./skills/ai-workflow-automation/references/templates.md) - Biểu mẫu copy-ready & ví dụ thực tế tiếng Việt.

---

## Cài đặt (Installation)

```bash
git clone https://github.com/vbc-official/ai-workflow-automation.git
```

### Antigravity (dạng Plugin)
Chép thư mục `ai-workflow-automation/` vào:
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\ai-workflow-automation\`
- **macOS / Linux:** `~/.gemini/config/plugins/ai-workflow-automation/`

### Antigravity / Gemini CLI / Claude Code / Codex / Cursor (dạng Skill độc lập)
Chép thư mục `skills/ai-workflow-automation/` vào thư mục skills tương ứng (`~/.gemini/config/skills/`, `~/.claude/skills/`, hoặc `.agents/skills/` trong dự án).

---

## Giấy phép

Phát hành theo giấy phép **[MIT License](./LICENSE)** - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (Cộng đồng Doanh nghiệp Việt Nam).
Thuộc bộ sưu tập [vbc-official/ai-skills](https://github.com/vbc-official/ai-skills).
