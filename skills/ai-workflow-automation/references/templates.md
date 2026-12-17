# Templates & Worked Example: AI Workflow Automation

## Template 1: Bảng Chấm điểm ROI Nút thắt Quy trình (Automation ROI Matrix)

Chấm điểm mỗi tiêu chí từ **1 (Rất thấp) đến 5 (Rất cao)**:
`Automation Score = Frequency x Time Saved x Error Risk` (Tối đa 125 điểm)

| Tên quy trình (As-Is) | Frequency (1–5) | Time Saved (1–5) | Error Risk (1–5) | Tổng điểm | Giờ tiết kiệm/tháng | Quyết định |
|---|---|---|---|---|---|---|
| Nhập liệu hóa đơn PDF vào phần mềm kế toán | 5 (Hàng ngày) | 4 (30p/ngày) | 5 (Sai MST/số tiền) | **100** | 11 giờ | **Làm ngay (Quick Win)** |
| Tổng hợp báo cáo doanh thu tuần từ 3 file Excel | 3 (Hàng tuần) | 4 (2h/tuần) | 3 (Lỗi công thức) | **36** | 8 giờ | Làm ở Pha 2 |
| Chúc mừng sinh nhật nhân viên nội bộ | 2 (Vài lần/tháng) | 1 (5p/lần) | 1 (Thấp) | **2** | < 1 giờ | Chưa cần ưu tiên |

---

## Template 2: Bản thiết kế Trigger–Condition–Action & An toàn (DLQ + HITL)

```text
[1. TRIGGER]
   - Nguồn: Email kế toán nhận file PDF hóa đơn / Webhook từ hệ thống bán hàng
[2. CONDITION & IDEMPOTENCY]
   - Kiểm tra file đính kèm hợp lệ (.pdf/.xml)
   - Tạo Idempotency Key: `hash(so_hoa_don + ma_so_thue_nguoi_ban)`
   - Tra cứu DB/Sheet: Nếu Key đã tồn tại -> Dừng & gắn tag "Duplicate"
[3. AI EXTRACT & VALIDATE]
   - Gọi LLM/OCR trích xuất JSON: {so_hd, ngay, mst, tong_tien, confidence_score}
   - Kiểm tra toán học: `tien_hang + thue_vat == tong_tien`
[4. HUMAN-IN-THE-LOOP GATE (HITL)]
   - Điều kiện rẽ nhánh: Nếu `confidence_score < 0.90` HOẶC `tong_tien > 10.000.000đ`
     -> Gửi Slack/Telegram cho Kế toán trưởng kèm 2 nút: [✅ Duyệt] [❌ Sửa tay]
   - Nếu đạt chuẩn -> Đi thẳng bước 5
[5. ACTION & DEAD-LETTER QUEUE (DLQ)]
   - Ghi dòng mới vào Google Sheets / ERP kế toán
   - Nếu API lỗi (timeout/500): Retry 3 lần (1p -> 5p -> 15p)
   - Vẫn lỗi: Lưu payload vào bảng `DLQ_Errors` + bắn cảnh báo khẩn cho IT/Kế toán
```

---

## Template 3: Checklist Nghiệm thu Shadow Mode -> Production

| Hạng mục kiểm tra | Tiêu chí đạt (Pass) | Người phụ trách |
|---|---|---|
| Độ chính xác trích xuất (Shadow Mode 7 ngày) | Khớp >= 95% so với nhân viên nhập tay | Process Owner |
| Kiểm thử trùng lặp (Idempotency) | Gửi lại cùng 1 email/webhook 3 lần chỉ tạo 1 bản ghi | Tech / Automation |
| Kiểm thử lỗi API (DLQ Alert) | Tắt kết nối đích -> Bản ghi vào `DLQ_Errors` + báo Slack < 1 phút | Tech / IT |
| Cổng duyệt HITL & Timeout | Bấm `Approve` chạy tiếp; quá 4h không duyệt tự nhắc lại | Quản lý trực tiếp |

---

## Worked Example (Ví dụ thực tế tại Việt Nam)

**Doanh nghiệp:** Công ty phân phối vật tư y tế quy mô 35 nhân sự tại TP.HCM. Mỗi ngày bộ phận Kế toán nhận 40–60 hóa đơn đầu vào (file PDF/XML qua email) và phải gõ tay từng dòng vào file tổng hợp trước khi đẩy lên phần mềm kế toán MISA.

1. **Chấm điểm ROI:** Frequency = 5, Time Saved = 5 (mất 2,5 giờ/ngày), Error Risk = 4 (hay gõ nhầm mã số thuế) -> **100/125 điểm**.
2. **Giải pháp triển khai (n8n + Google Sheets + Telegram Bot):**
   - **Trigger:** n8n tự động quét hộp thư `hoadon@congty.vn` mỗi 10 phút.
   - **Idempotency:** Dùng `Số hóa đơn + Ký hiệu + MST người bán` làm khóa duy nhất để không bao giờ nhập trùng hóa đơn gửi lại.
   - **Transform:** File XML đọc trực tiếp 100% chính xác; file PDF/ảnh qua AI OCR trả về JSON chuẩn hóa.
   - **HITL Gate:** Các hóa đơn giá trị > 20 triệu đồng hoặc ảnh chụp mờ (confidence < 90%) được gửi qua Telegram cho Kế toán viên bấm nút **Duyệt** trong 5 giây trước khi ghi vào bảng chính.
   - **DLQ:** Hóa đơn không đọc được định dạng bị đẩy vào thư mục `Can_Xu_Ly_Tay` và báo Slack cuối ngày.
3. **Lộ trình & Kết quả:**
   - Tuần 1 chạy *Shadow Mode* đối chiếu với người làm thật để tinh chỉnh prompt. Tuần 2 chạy chính thức.
   - **Hiệu quả:** Giảm thời gian xử lý hóa đơn từ **2,5 giờ/ngày xuống 15 phút/ngày** (tiết kiệm ~45 giờ/tháng), tỷ lệ sai sót mã số thuế về **0%**.
