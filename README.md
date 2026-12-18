# Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-mutual-nda-confidentiality` | **Giấy phép:** MIT

Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual Non-Disclosure Agreement - NDA) trước khi đàm phán hợp tác, M&A, gọi vốn hoặc chia sẻ bí mật kinh doanh, mã nguồn, danh sách khách hàng và dữ liệu nhạy cảm.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 5 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hai doanh nghiệp chuẩn bị trao đổi tài liệu kỹ thuật, báo cáo tài chính, công thức sản phẩm hoặc kế hoạch M&A/liên doanh.
- Thuê nhà thầu công nghệ, tư vấn chiến lược hoặc đối tác OEM cần tiếp cận hệ thống dữ liệu nội bộ.
- Cần bảo vệ bí mật kinh doanh và danh sách khách hàng trong quá trình đàm phán dù sau đó có ký hợp đồng chính thức hay không.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-mutual-nda-confidentiality` để thực hiện: Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 91/2015/QH13 (quyền tài sản, nghĩa vụ bảo mật thông tin và bồi thường thiệt hại).
- Luật Sở hữu trí tuệ (Điều 4, 84, 127: Bảo hộ Bí mật kinh doanh).
- Luật Cạnh tranh 23/2018/QH14 (cấm hành vi xâm phạm thông tin bí mật trong kinh doanh), Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP.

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
| **Thông tin hai Bên ký kết** | Tên pháp nhân, MST, địa chỉ, người đại diện theo pháp luật của cả Bên tiết lộ và Bên nhận. |
| **Mục đích tiết lộ thông tin** | Phạm vi dự án/giao dịch đang đàm phán (ví dụ: thẩm định hợp tác sản xuất, tích hợp API). |
| **Danh mục Thông tin mật** | Dữ liệu tài chính, mã nguồn, công thức, danh sách khách hàng, bảng giá, thông tin truyền miệng có xác nhận. |
| **Thời hạn bảo mật** | Thời hạn hiệu lực thỏa thuận và thời gian duy trì nghĩa vụ bảo mật sau khi chấm dứt (thường 02-05 năm, hoặc vô thời hạn với bí mật kinh doanh). |
| **Chế tài vi phạm** | Mức phạt vi phạm/bồi thường thiệt hại ấn định trước và quyền yêu cầu biện pháp khẩn cấp tạm thời. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin hai Bên ký kết": "<Tên pháp nhân, MST, địa chỉ, người đại diện theo>",
  "Mục đích tiết lộ thông tin": "<Phạm vi dự án/giao dịch đang đàm phán (ví dụ: th>",
  "Danh mục Thông tin mật": "<Dữ liệu tài chính, mã nguồn, công thức, danh sác>",
  "Thời hạn bảo mật": "<Thời hạn hiệu lực thỏa thuận và thời gian duy tr>",
  "Chế tài vi phạm": "<Mức phạt vi phạm/bồi thường thiệt hại ấn định tr>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Định nghĩa rộng và rõ ràng phạm vi Thông tin mật
  - Liệt kê đầy đủ các dạng thông tin mật: văn bản giấy, file điện tử, mã nguồn, mẫu vật, dữ liệu cá nhân và thông tin trao đổi miệng (nếu được xác nhận bằng văn bản trong vòng 07-15 ngày).
  - Bao gồm cả bản thân việc hai bên đang đàm phán dự án cũng là Thông tin mật.

### Bước 2: Liệt kê các trường hợp Ngoại lệ không bị coi là vi phạm
  - Thông tin đã công khai hợp pháp trước đó không do lỗi của Bên nhận.
  - Thông tin Bên nhận tự phát triển độc lập, nhận hợp pháp từ bên thứ ba không bị ràng buộc bảo mật, hoặc buộc phải cung cấp theo yêu cầu bằng văn bản của cơ quan nhà nước có thẩm quyền (phải thông báo trước cho Bên tiết lộ nếu pháp luật cho phép).

### Bước 3: Quy định Nghĩa vụ bảo vệ và Giới hạn người tiếp cận (Need-to-know)
  - Bên nhận chỉ được sử dụng Thông tin mật cho đúng Mục đích đã thỏa thuận, không được dùng để tự cạnh tranh.
  - Chỉ được chia sẻ cho nhân viên, luật sư, kiểm toán viên thực sự cần biết (Need-to-know basis) và các đối tượng này phải bị ràng buộc bởi nghĩa vụ bảo mật tương đương.

### Bước 4: Thiết lập cơ chế Hoàn trả hoặc Tiêu hủy Thông tin mật
  - Khi kết thúc đàm phán hoặc có yêu cầu bằng văn bản, Bên nhận phải hoàn trả hoặc tiêu hủy toàn bộ tài liệu mật và bản sao trong vòng 07-15 ngày.
  - Cung cấp Giấy xác nhận đã tiêu hủy (Certificate of Destruction) do người có thẩm quyền ký, ngoại trừ bản sao lưu hệ thống tự động (backup) vẫn tiếp tục chịu ràng buộc bảo mật.

### Bước 5: Cài đặt Chế tài vi phạm, Bồi thường và Điều khoản Không ràng buộc giao dịch
  - Khẳng định việc ký NDA không bắt buộc các bên phải ký hợp đồng chính thức và không cấp bất kỳ quyền sở hữu trí tuệ nào.
  - Quy định trách nhiệm bồi thường toàn bộ thiệt hại thực tế (kèm mức phạt vi phạm theo thỏa thuận dân sự/thương mại) và quyền yêu cầu Tòa án áp dụng biện pháp khẩn cấp tạm thời ngăn chặn phát tán.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 02 tầng thời hạn: Thời hạn trao đổi thông tin (ví dụ 01 năm) tách biệt với Thời hạn duy trì nghĩa vụ bảo mật (ví dụ 03-05 năm kể từ ngày chấm dứt, riêng bí mật kinh doanh bảo mật chừng nào còn giá trị bí mật).
- Nếu không xác định được mức thiệt hại bằng tiền ngay lập tức, nên quy định rõ nguyên tắc tính bồi thường gồm chi phí khắc phục sự cố, chi phí luật sư và lợi nhuận bị mất hợp lý.
- Hợp đồng dân sự thuần túy (NDA) không bị giới hạn trần phạt 8% như Luật Thương mại, nhưng nếu gắn với hoạt động thương mại thì nên tách rõ điều khoản phạt và điều khoản bồi thường thiệt hại.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Yêu cầu mọi tài liệu mật đều phải đóng dấu 'MẬT/CONFIDENTIAL' mới được bảo vệ, khiến những thông tin gửi qua email/chat bị lọt ra ngoài mà không kiện được.
- [!] Quên quy định nghĩa vụ của Bên nhận đối với nhân viên hoặc nhà thầu phụ của chính họ khi tiếp cận thông tin mật.
- [!] Không tách bạch thời hạn hiệu lực thỏa thuận và thời hạn bảo mật sau khi chấm dứt đàm phán.

### Checklist đầu ra bắt buộc
- [ ] Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA) chuẩn pháp luật Việt Nam.
- [ ] Định nghĩa Thông tin mật, các trường hợp ngoại lệ và nguyên tắc Need-to-know.
- [ ] Quy trình hoàn trả/tiêu hủy tài liệu mật và xác nhận bằng văn bản.
- [ ] Điều khoản không cam kết giao dịch, bảo lưu IP và chế tài bồi thường thiệt hại.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-mutual-nda-confidentiality.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-mutual-nda-confidentiality` (Windows) hoặc `~/.gemini/config/plugins/ctr-mutual-nda-confidentiality` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-mutual-nda-confidentiality/` vào `.agents/skills/ctr-mutual-nda-confidentiality` hoặc `.claude/skills/ctr-mutual-nda-confidentiality`.

### Cấu trúc tệp trong Repository
```text
ctr-mutual-nda-confidentiality/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-mutual-nda-confidentiality/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
