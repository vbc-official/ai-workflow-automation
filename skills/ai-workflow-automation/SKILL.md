---
name: ai-workflow-automation
description: Phân tích quy trình nghiệp vụ, chấm điểm ROI nút thắt cổ chai (Frequency x Time Saved x Error Risk) và thiết kế kiến trúc tự động hóa Trigger-Condition-Action (n8n, Make, Zapier, Power Automate, Python) có idempotency, xử lý lỗi DLQ và cổng duyệt Human-in-the-Loop.
metadata:
  code: AI-56
  title: "AI Workflow Automation"
  group: "Có thể thu phí"
  priority: null
  score: null
  target_users: "Doanh nghiệp mọi quy mô"
  menu_categories:
    - "New Skills"
    - "Automation"
  version: "1.0.0"
---

# AI Workflow Automation

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.

Skill giúp doanh nghiệp mọi quy mô rà soát các tác vụ lặp lại, ưu tiên hóa quy trình mang lại ROI cao nhất và thiết kế kiến trúc workflow tự động hóa bền vững, an toàn dữ liệu, sẵn sàng đưa vào vận hành thực tế.

## Khi nào kích hoạt (When to Use)

- Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót.
- Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (**Automation ROI Scoring**).
- Cần bản thiết kế kỹ thuật chi tiết theo mô hình **Trigger - Condition - Action** để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script.
- Cần bổ sung cơ chế bảo vệ cho workflow hiện có: chống chạy trùng (**Idempotency**), xử lý lỗi/Dead-Letter Alert và bước duyệt của con người (**Human-in-the-Loop**).
- Cần chuyển đổi quy trình xử lý chứng từ, email, PDF hoặc form khách hàng sang trích xuất dữ liệu có cấu trúc bằng AI có kiểm soát chất lượng.
- Không dùng cho các bài toán tối ưu chiến lược kinh doanh thuần túy không liên quan đến quy trình vận hành hoặc chỉ hỏi cách dùng 1 phím tắt Excel đơn lẻ.

## Thông tin đầu vào & Khai thác ngữ cảnh (Inputs & Smart Defaults)

Hỏi ngắn gọn tối đa 3-4 câu nếu thiếu thông tin; áp dụng mặc định thông minh để xuất bản thiết kế ngay:

| Tham số đầu vào | Giá trị mặc định (Smart Default) | Ghi chú khai thác |
|---|---|---|
| Danh sách tác vụ lặp lại | Quy trình người dùng mô tả (hoặc chọn top 3 tác vụ văn phòng) | Cần biết tần suất và thời gian làm thủ công |
| Hệ sinh thái phần mềm đang dùng | Google Workspace / Microsoft 365 + CRM / Sheet | Xác định khả năng kết nối API/Webhook |
| Nền tảng Automation ưu tiên | n8n (linh hoạt, tiết kiệm) hoặc Power Automate (nếu dùng M365) | Có thể đề xuất Python script nếu xử lý file lớn |
| Yêu cầu kiểm soát rủi ro | Human-in-the-Loop cho giao dịch tài chính / email gửi hàng loạt | Tránh AI/Bot gửi nhầm thông tin nhạy cảm |
| Chi phí nhân sự tham chiếu | ~100.000-150.000đ / giờ công văn phòng | Dùng tính toán Break-even Point và ROI |
| Mục tiêu SLA hoàn thành | Giảm >= 70% thời gian xử lý thủ công | Làm cơ sở nghiệm thu sau giai đoạn Pilot |

## Quy trình thực hiện chuẩn (Step-by-Step Workflow)

### Bước 1: Process Mining & Chấm điểm ROI nút thắt (Bottleneck Scoring)
- Liệt kê các bước trong quy trình hiện tại (As-Is): Ai làm, làm trên công cụ nào, đầu vào/đầu ra là gì, mất bao nhiêu phút/lần.
- Chấm điểm ưu tiên tự động hóa (thang 1-5 cho mỗi tiêu chí):
  $$\text{Automation Score} = \text{Frequency (Tần suất)} \times \text{Time Saved (Thời gian tiết kiệm)} \times \text{Error Risk (Rủi ro sai sót thủ công)}$$
- Chọn quy trình có điểm cao nhất và ít phụ thuộc hệ thống đóng (legacy) nhất để làm **Quick Win** trước.

### Bước 2: Thiết kế kiến trúc Trigger - Condition - Action (To-Be)
- **Trigger (Kích hoạt)**: Webhook thời gian thực, email đến, form submit, hoặc lịch chạy Cron (Scheduled).
- **Condition & Transform (Điều kiện & Biến đổi)**: Lọc dữ liệu rác, chuẩn hóa định dạng ngày/tiền tệ, gọi AI (LLM) trích xuất dữ liệu có cấu trúc (JSON Schema) nếu đầu vào là văn bản/PDF tự do.
- **Action (Hành động)**: Ghi vào Database/Sheet/CRM, tạo chứng từ, gửi thông báo Slack/Teams/Zalo.
- Áp dụng **Schema Validation** (kiểm tra đủ trường bắt buộc, đúng kiểu dữ liệu) trước khi cho phép dữ liệu đi vào bước ghi hệ thống đích.

### Bước 3: Thiết kế độ tin cậy (Idempotency, Error Handling & DLQ)
- **Idempotency Key**: Tạo khóa duy nhất (ví dụ `hash(source_id + timestamp_bucket)` hoặc `invoice_number`) kiểm tra trước khi ghi dữ liệu để tránh tạo trùng bản ghi khi chạy lại.
- **Error Handling & Dead-Letter Queue (DLQ)**: Bọc các bước gọi API ngoài trong cơ chế Retry (tối đa 3 lần, backoff lũy tiến). Nếu vẫn lỗi, đẩy payload vào bảng `DLQ_Failed_Jobs` và bắn cảnh báo ngay kèm link chạy lại.
- Tách biệt thông tin nhạy cảm (API Keys, Webhook Secret) vào **Credentials Vault / Environment Variables**, tuyệt đối không hardcode trong code hoặc prompt.

### Bước 4: Cài đặt cổng duyệt Human-in-the-Loop (HITL)
- Xác định các điểm nhạy cảm không được tự động 100% (ví dụ: chi tiền > 5 triệu, gửi email cho > 50 khách VIP, độ tin cậy OCR/AI < 90%).
- Thiết kế nút duyệt nhanh (**Approve / Reject / Edit**) qua Slack/Telegram/Email trước khi workflow đi tiếp bước thực thi cuối cùng.
- Đặt **Timeout Escalation**: nếu người duyệt không phản hồi sau X giờ, tự động nhắc lại hoặc chuyển cấp quản lý cao hơn xử lý.

### Bước 5: Kế hoạch triển khai & Đo lường hiệu quả
- Đề xuất lộ trình 3 pha: **Shadow Mode** (chạy ngầm đối chiếu với người làm 1 tuần) -> **Pilot với HITL** -> **Full Automation**.
- Định nghĩa chỉ số nghiệm thu: Số giờ tiết kiệm/tháng, tỷ lệ lỗi giảm (%), thời gian hoàn thành SLA.
- Soạn tài liệu **Runbook vận hành** ngắn gọn (ai nhận cảnh báo, cách xử lý khi có bản ghi rơi vào DLQ).

## Cấu trúc đầu ra (Output Deliverable Blueprint)

1. **Bảng chấm điểm ROI Quy trình (Process Audit & ROI Matrix)**:
   - So sánh quy trình As-Is vs To-Be, chấm điểm `Frequency x Time Saved x Error Risk` và tính toán giờ công/chi phí tiết kiệm dự kiến.
   - Đánh giá Break-even Point giữa chi phí công cụ automation và giá trị giờ công tiết kiệm được.
2. **Sơ đồ & Đặc tả Trigger-Condition-Action**:
   - Mô tả từng bước node/module, ánh xạ dữ liệu JSON đầu vào/ra, Schema Validation và công cụ đề xuất (n8n/Make/Power Automate/Python).
   - Quy định rõ giới hạn Rate Limit của từng API ngoài và cách chia nhỏ batch khi xử lý dữ liệu lớn.
3. **Kiến trúc An toàn & Kiểm soát lỗi**:
   - Quy tắc **Idempotency Key**, luồng **Retry & Dead-Letter Queue (DLQ)**, quản lý Credentials Vault và vị trí đặt cổng **Human-in-the-Loop** (kèm Timeout Escalation).
   - Quy trình **Data Retention & Audit Log**: lưu vết ai đã duyệt, thời điểm chạy và payload đầu vào/ra trong tối thiểu 90 ngày.
4. **Kế hoạch Test, Rollout & Runbook**:
   - 3 test case bắt buộc (Happy path, Duplicate input, API failure), lộ trình Shadow Mode -> Pilot -> Production và hướng dẫn xử lý sự cố cơ bản.
   - Chỉ số nghiệm thu định lượng: giờ công tiết kiệm/tháng, tỷ lệ lỗi giảm (%), thời gian SLA hoàn thành tác vụ.

## Tiêu chuẩn chất lượng & Kiểm chứng (Validation Checklist)

Đối chiếu bản thiết kế với các tiêu chuẩn sau và tham khảo mẫu triển khai tại [references/templates.md](./references/templates.md):

- [ ] Có bảng tính **ROI Scoring** (`Frequency x Time Saved x Error Risk`) để chứng minh lý do chọn quy trình tự động hóa.
- [ ] Kiến trúc **Trigger-Condition-Action** ghi rõ công cụ cụ thể, định dạng dữ liệu trao đổi và không phụ thuộc bước thủ công ẩn.
- [ ] Có cơ chế **Idempotency** chống trùng lặp dữ liệu và **Dead-Letter Alert** khi API/hệ thống đích gặp sự cố.
- [ ] Có ít nhất 1 cổng **Human-in-the-Loop** cho các tác vụ rủi ro cao hoặc bước AI trích xuất có độ tin cậy thấp.
- [ ] Kèm lộ trình **Shadow Mode -> Pilot -> Production** và chỉ số đo lường trước/sau rõ ràng.
- [ ] Thông tin bảo mật (API Key, Token) được tách riêng khỏi logic workflow và có hướng dẫn phân quyền tối thiểu (Least Privilege).
- [ ] Có Runbook xử lý sự cố DLQ để nhân sự vận hành không chuyên kỹ thuật vẫn có thể kiểm tra và chạy lại an toàn.
- [ ] Có cơ chế lưu **Audit Log** tối thiểu 90 ngày (ghi nhận người duyệt HITL, thời gian chạy và trạng thái kết quả).
- [ ] Đã kiểm tra **Break-even Point** đảm bảo chi phí công cụ automation thấp hơn giá trị giờ công tiết kiệm được.
- [ ] Đã thiết lập cảnh báo **Timeout Escalation** nếu người duyệt HITL không phản hồi trong khung SLA quy định.
