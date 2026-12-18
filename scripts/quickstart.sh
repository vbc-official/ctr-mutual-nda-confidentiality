#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="114"
SKILL_SLUG="ctr-mutual-nda-confidentiality"
REPO_URL="https://github.com/vbc-official/ctr-mutual-nda-confidentiality.git"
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
  printf '  - %s: %s\n' "Thông tin hai Bên ký kết" "Tên pháp nhân, MST, địa chỉ, người đại diện theo pháp luật của cả Bên tiết lộ và Bên nhận."
  printf '  - %s: %s\n' "Mục đích tiết lộ thông tin" "Phạm vi dự án/giao dịch đang đàm phán (ví dụ: thẩm định hợp tác sản xuất, tích hợp API)."
  printf '  - %s: %s\n' "Danh mục Thông tin mật" "Dữ liệu tài chính, mã nguồn, công thức, danh sách khách hàng, bảng giá, thông tin truyền miệng có xác nhận."
  printf '  - %s: %s\n' "Thời hạn bảo mật" "Thời hạn hiệu lực thỏa thuận và thời gian duy trì nghĩa vụ bảo mật sau khi chấm dứt (thường 02-05 năm, hoặc vô thời hạn với bí mật kinh doanh)."
  printf '  - %s: %s\n' "Chế tài vi phạm" "Mức phạt vi phạm/bồi thường thiệt hại ấn định trước và quyền yêu cầu biện pháp khẩn cấp tạm thời."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA) chuẩn pháp luật Việt Nam."
  printf '%s\n' "2. [ ] Định nghĩa Thông tin mật, các trường hợp ngoại lệ và nguyên tắc Need-to-know."
  printf '%s\n' "3. [ ] Quy trình hoàn trả/tiêu hủy tài liệu mật và xác nhận bằng văn bản."
  printf '%s\n' "4. [ ] Điều khoản không cam kết giao dịch, bảo lưu IP và chế tài bồi thường thiệt hại."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Định nghĩa rộng và rõ ràng phạm vi Thông tin mật"
  printf '   - %s\n' "Liệt kê đầy đủ các dạng thông tin mật: văn bản giấy, file điện tử, mã nguồn, mẫu vật, dữ liệu cá nhân và thông tin trao đổi miệng (nếu được xác nhận bằng văn bản trong vòng 07-15 ngày)."
  printf '   - %s\n' "Bao gồm cả bản thân việc hai bên đang đàm phán dự án cũng là Thông tin mật."
  printf '%s\n' "2. Liệt kê các trường hợp Ngoại lệ không bị coi là vi phạm"
  printf '   - %s\n' "Thông tin đã công khai hợp pháp trước đó không do lỗi của Bên nhận."
  printf '   - %s\n' "Thông tin Bên nhận tự phát triển độc lập, nhận hợp pháp từ bên thứ ba không bị ràng buộc bảo mật, hoặc buộc phải cung cấp theo yêu cầu bằng văn bản của cơ quan nhà nước có thẩm quyền (phải thông báo trước cho Bên tiết lộ nếu pháp luật cho phép)."
  printf '%s\n' "3. Quy định Nghĩa vụ bảo vệ và Giới hạn người tiếp cận (Need-to-know)"
  printf '   - %s\n' "Bên nhận chỉ được sử dụng Thông tin mật cho đúng Mục đích đã thỏa thuận, không được dùng để tự cạnh tranh."
  printf '   - %s\n' "Chỉ được chia sẻ cho nhân viên, luật sư, kiểm toán viên thực sự cần biết (Need-to-know basis) và các đối tượng này phải bị ràng buộc bởi nghĩa vụ bảo mật tương đương."
  printf '%s\n' "4. Thiết lập cơ chế Hoàn trả hoặc Tiêu hủy Thông tin mật"
  printf '   - %s\n' "Khi kết thúc đàm phán hoặc có yêu cầu bằng văn bản, Bên nhận phải hoàn trả hoặc tiêu hủy toàn bộ tài liệu mật và bản sao trong vòng 07-15 ngày."
  printf '   - %s\n' "Cung cấp Giấy xác nhận đã tiêu hủy (Certificate of Destruction) do người có thẩm quyền ký, ngoại trừ bản sao lưu hệ thống tự động (backup) vẫn tiếp tục chịu ràng buộc bảo mật."
  printf '%s\n' "5. Cài đặt Chế tài vi phạm, Bồi thường và Điều khoản Không ràng buộc giao dịch"
  printf '   - %s\n' "Khẳng định việc ký NDA không bắt buộc các bên phải ký hợp đồng chính thức và không cấp bất kỳ quyền sở hữu trí tuệ nào."
  printf '   - %s\n' "Quy định trách nhiệm bồi thường toàn bộ thiệt hại thực tế (kèm mức phạt vi phạm theo thỏa thuận dân sự/thương mại) và quyền yêu cầu Tòa án áp dụng biện pháp khẩn cấp tạm thời ngăn chặn phát tán."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 02 tầng thời hạn: Thời hạn trao đổi thông tin (ví dụ 01 năm) tách biệt với Thời hạn duy trì nghĩa vụ bảo mật (ví dụ 03-05 năm kể từ ngày chấm dứt, riêng bí mật kinh doanh bảo mật chừng nào còn giá trị bí mật)."
  printf '  * %s\n' "Nếu không xác định được mức thiệt hại bằng tiền ngay lập tức, nên quy định rõ nguyên tắc tính bồi thường gồm chi phí khắc phục sự cố, chi phí luật sư và lợi nhuận bị mất hợp lý."
  printf '  * %s\n' "Hợp đồng dân sự thuần túy (NDA) không bị giới hạn trần phạt 8% như Luật Thương mại, nhưng nếu gắn với hoạt động thương mại thì nên tách rõ điều khoản phạt và điều khoản bồi thường thiệt hại."
    ;;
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
