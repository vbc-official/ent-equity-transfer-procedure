# Chuyển nhượng phần vốn góp và cổ phần nội bộ

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Kho độc lập:** `vbc-official/ent-equity-transfer-procedure` | **Giấy phép:** MIT

Hướng dẫn quy trình chuyển nhượng phần vốn góp trong Công ty TNHH và chuyển nhượng cổ phần trong Công ty Cổ phần, bao gồm quyền ưu tiên mua trước, hợp đồng chuyển nhượng, kê khai thuế TNCN/TNDN và cập nhật ĐKKD.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Chuyển nhượng phần vốn góp và cổ phần nội bộ** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Thành viên Công ty TNHH hoặc cổ đông Công ty Cổ phần chuyển nhượng một phần hoặc toàn bộ vốn cho thành viên/cổ đông khác hoặc người ngoài.
- Cần soạn Hợp đồng chuyển nhượng, Biên bản thanh lý và thực hiện thủ tục kê khai thuế chuyển nhượng vốn/chứng khoán.
- Cần xác định trường hợp nào phải thông báo thay đổi trên Cổng thông tin ĐKDN và trường hợp nào chỉ cập nhật Sổ cổ đông.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ent-equity-transfer-procedure` để thực hiện: Chuyển nhượng phần vốn góp và cổ phần nội bộ."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Chuyển nhượng phần vốn góp và cổ phần nội bộ."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Chuyển nhượng phần vốn góp và cổ phần nội bộ."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp số 59/2020/QH14 (Điều 52 về chuyển nhượng phần vốn góp TNHH 2TV; Điều 127 về chuyển nhượng cổ phần).
- Luật Thuế Thu nhập cá nhân và Thông tư 111/2013/TT-BTC (thuế suất 20% trên thu nhập tính thuế đối với chuyển nhượng vốn TNHH hoặc 0.1% trên giá bán đối với chuyển nhượng cổ phần).
- Nghị định hướng dẫn về đăng ký doanh nghiệp hiện hành.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin Bên chuyển nhượng và Bên nhận** | CCCD/Giấy chứng nhận ĐKDN của bên bán và bên mua, quan hệ sở hữu hiện tại trong công ty. |
| **Giá trị và tỷ lệ chuyển nhượng** | Số vốn góp (hoặc số lượng cổ phần) chuyển nhượng, giá chuyển nhượng trên hợp đồng và hình thức thanh toán. |
| **Loại hình công ty hiện tại** | Công ty TNHH 1TV, TNHH 2TV hay Công ty Cổ phần (và có cổ đông là nhà đầu tư nước ngoài hay không). |
| **Thời điểm thành lập công ty** | Kiểm tra xem Công ty Cổ phần có đang trong giai đoạn hạn chế chuyển nhượng 3 năm của cổ đông sáng lập hay không. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin Bên chuyển nhượng và Bên nhận": "<CCCD/Giấy chứng nhận ĐKDN của bên bán và bên mua>",
  "Giá trị và tỷ lệ chuyển nhượng": "<Số vốn góp (hoặc số lượng cổ phần) chuyển nhượng>",
  "Loại hình công ty hiện tại": "<Công ty TNHH 1TV, TNHH 2TV hay Công ty Cổ phần (>",
  "Thời điểm thành lập công ty": "<Kiểm tra xem Công ty Cổ phần có đang trong giai >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra quyền ưu tiên mua và điều kiện chuyển nhượng
  - Với TNHH 2TV: Bên bán phải chào bán phần vốn góp đó cho các thành viên còn lại theo tỷ lệ tương ứng trong vòng 30 ngày trước khi bán cho người ngoài.
  - Với Công ty Cổ phần: Kiểm tra xem cổ phần có thuộc diện cổ phần phổ thông của cổ đông sáng lập trong 3 năm đầu (cần ĐHĐCĐ chấp thuận nếu bán cho người ngoài) hay không.

### Bước 2: Ký kết Hợp đồng chuyển nhượng và thanh toán
  - Soạn thảo và ký Hợp đồng chuyển nhượng phần vốn góp hoặc Hợp đồng chuyển nhượng cổ phần, kèm Biên bản thanh lý hợp đồng.
  - Thực hiện thanh toán qua chuyển khoản ngân hàng (đặc biệt lưu ý nếu có yếu tố tổ chức hoặc nhà đầu tư nước ngoài).

### Bước 3: Kê khai và nộp thuế chuyển nhượng vốn/chứng khoán
  - Tính toán và nộp tờ khai thuế TNCN (Mẫu 04/CNV-TNCN) trong vòng 10 ngày kể từ ngày hợp đồng chuyển nhượng có hiệu lực (hoặc theo quy định kê khai thay).
  - Lưu giữ chứng từ nộp thuế làm căn cứ chứng minh hoàn thành nghĩa vụ thuế.

### Bước 4: Cập nhật Sổ nội bộ và nộp hồ sơ đăng ký thay đổi (nếu thuộc diện bắt buộc)
  - Với TNHH 1TV (chuyển nhượng toàn bộ -> đổi chủ sở hữu) hoặc TNHH 2TV (thay đổi thành viên/tỷ lệ vốn): Nộp hồ sơ thay đổi nội dung ĐKDN trong 10 ngày.
  - Với Công ty Cổ phần: Cập nhật Sổ đăng ký cổ đông; chỉ thông báo với Phòng ĐKKD nếu thay đổi cổ đông là nhà đầu tư nước ngoài hoặc chuyển đổi loại hình.

### Bước 5: Kiểm tra tác động chuyển đổi loại hình và UBO
  - Kiểm tra xem việc chuyển nhượng có làm giảm số thành viên TNHH 2TV xuống còn 01 thành viên (phải chuyển sang TNHH 1TV) hay tăng lên quá 50 thành viên.
  - Rà soát và cập nhật lại thông tin Chủ sở hữu hưởng lợi (UBO) nếu việc chuyển nhượng làm thay đổi người nắm giữ từ 25% vốn/quyền biểu quyết trở lên.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thuế TNCN chuyển nhượng phần vốn góp (TNHH): Thuế = (Giá chuyển nhượng - Giá mua/vốn góp ban đầu - Chi phí hợp lý) x 20%.
- Thuế TNCN chuyển nhượng cổ phần (Công ty Cổ phần): Thuế = Giá chuyển nhượng x 0,1% (tính trên từng lần chuyển nhượng, bất kể lãi hay lỗ).
- Thời hạn nộp hồ sơ khai thuế TNCN: Chậm nhất là ngày thứ 10 kể từ ngày hợp đồng chuyển nhượng có hiệu lực.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Bán vốn góp TNHH 2TV cho người ngoài mà không làm thông báo chào bán 30 ngày cho các thành viên hiện hữu dẫn đến giao dịch có nguy cơ bị tuyên vô hiệu.
- [!] Quên kê khai và nộp thuế TNCN 0,1% khi chuyển nhượng cổ phần (kể cả khi bán bằng mệnh giá không có lãi vẫn phải khai nộp 0,1%).
- [!] Chuyển nhượng phần vốn góp làm công ty TNHH 2TV chỉ còn 1 thành viên nhưng chỉ nộp hồ sơ thay đổi thành viên mà quên làm thủ tục chuyển đổi loại hình sang TNHH 1TV.

### Checklist đầu ra bắt buộc
- [ ] Thông báo chào bán phần vốn góp (đối với TNHH 2TV) hoặc Nghị quyết ĐHĐCĐ (nếu cổ đông sáng lập bán ra ngoài trong 3 năm).
- [ ] Hợp đồng chuyển nhượng vốn góp/cổ phần và Biên bản thanh lý xác nhận hoàn tất thanh toán.
- [ ] Hướng dẫn kê khai thuế TNCN (tính thuế 20% hoặc 0,1%) và mẫu tờ khai tương ứng.
- [ ] Bộ hồ sơ thay đổi đăng ký doanh nghiệp (nếu thuộc diện phải đăng ký) và cập nhật Sổ thành viên/cổ đông.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ent-equity-transfer-procedure.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ent-equity-transfer-procedure` (Windows) hoặc `~/.gemini/config/plugins/ent-equity-transfer-procedure` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ent-equity-transfer-procedure/` vào `.agents/skills/ent-equity-transfer-procedure` hoặc `.claude/skills/ent-equity-transfer-procedure`.

### Cấu trúc tệp trong Repository
```text
ent-equity-transfer-procedure/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ent-equity-transfer-procedure/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
