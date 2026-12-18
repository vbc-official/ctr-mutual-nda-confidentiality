#!/usr/bin/env python3
"""Python runner and input validator for ctr-mutual-nda-confidentiality."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "114",
  "slug": "ctr-mutual-nda-confidentiality",
  "title": "Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)",
  "description": "Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual Non-Disclosure Agreement - NDA) trước khi đàm phán hợp tác, M&A, gọi vốn hoặc chia sẻ bí mật kinh doanh, mã nguồn, danh sách khách hàng và dữ liệu nhạy cảm.",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin hai Bên ký kết",
      "detail": "Tên pháp nhân, MST, địa chỉ, người đại diện theo pháp luật của cả Bên tiết lộ và Bên nhận."
    },
    {
      "field": "Mục đích tiết lộ thông tin",
      "detail": "Phạm vi dự án/giao dịch đang đàm phán (ví dụ: thẩm định hợp tác sản xuất, tích hợp API)."
    },
    {
      "field": "Danh mục Thông tin mật",
      "detail": "Dữ liệu tài chính, mã nguồn, công thức, danh sách khách hàng, bảng giá, thông tin truyền miệng có xác nhận."
    },
    {
      "field": "Thời hạn bảo mật",
      "detail": "Thời hạn hiệu lực thỏa thuận và thời gian duy trì nghĩa vụ bảo mật sau khi chấm dứt (thường 02-05 năm, hoặc vô thời hạn với bí mật kinh doanh)."
    },
    {
      "field": "Chế tài vi phạm",
      "detail": "Mức phạt vi phạm/bồi thường thiệt hại ấn định trước và quyền yêu cầu biện pháp khẩn cấp tạm thời."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Định nghĩa rộng và rõ ràng phạm vi Thông tin mật",
      "actions": [
        "Liệt kê đầy đủ các dạng thông tin mật: văn bản giấy, file điện tử, mã nguồn, mẫu vật, dữ liệu cá nhân và thông tin trao đổi miệng (nếu được xác nhận bằng văn bản trong vòng 07-15 ngày).",
        "Bao gồm cả bản thân việc hai bên đang đàm phán dự án cũng là Thông tin mật."
      ]
    },
    {
      "stepTitle": "Liệt kê các trường hợp Ngoại lệ không bị coi là vi phạm",
      "actions": [
        "Thông tin đã công khai hợp pháp trước đó không do lỗi của Bên nhận.",
        "Thông tin Bên nhận tự phát triển độc lập, nhận hợp pháp từ bên thứ ba không bị ràng buộc bảo mật, hoặc buộc phải cung cấp theo yêu cầu bằng văn bản của cơ quan nhà nước có thẩm quyền (phải thông báo trước cho Bên tiết lộ nếu pháp luật cho phép)."
      ]
    },
    {
      "stepTitle": "Quy định Nghĩa vụ bảo vệ và Giới hạn người tiếp cận (Need-to-know)",
      "actions": [
        "Bên nhận chỉ được sử dụng Thông tin mật cho đúng Mục đích đã thỏa thuận, không được dùng để tự cạnh tranh.",
        "Chỉ được chia sẻ cho nhân viên, luật sư, kiểm toán viên thực sự cần biết (Need-to-know basis) và các đối tượng này phải bị ràng buộc bởi nghĩa vụ bảo mật tương đương."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế Hoàn trả hoặc Tiêu hủy Thông tin mật",
      "actions": [
        "Khi kết thúc đàm phán hoặc có yêu cầu bằng văn bản, Bên nhận phải hoàn trả hoặc tiêu hủy toàn bộ tài liệu mật và bản sao trong vòng 07-15 ngày.",
        "Cung cấp Giấy xác nhận đã tiêu hủy (Certificate of Destruction) do người có thẩm quyền ký, ngoại trừ bản sao lưu hệ thống tự động (backup) vẫn tiếp tục chịu ràng buộc bảo mật."
      ]
    },
    {
      "stepTitle": "Cài đặt Chế tài vi phạm, Bồi thường và Điều khoản Không ràng buộc giao dịch",
      "actions": [
        "Khẳng định việc ký NDA không bắt buộc các bên phải ký hợp đồng chính thức và không cấp bất kỳ quyền sở hữu trí tuệ nào.",
        "Quy định trách nhiệm bồi thường toàn bộ thiệt hại thực tế (kèm mức phạt vi phạm theo thỏa thuận dân sự/thương mại) và quyền yêu cầu Tòa án áp dụng biện pháp khẩn cấp tạm thời ngăn chặn phát tán."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 02 tầng thời hạn: Thời hạn trao đổi thông tin (ví dụ 01 năm) tách biệt với Thời hạn duy trì nghĩa vụ bảo mật (ví dụ 03-05 năm kể từ ngày chấm dứt, riêng bí mật kinh doanh bảo mật chừng nào còn giá trị bí mật).",
    "Nếu không xác định được mức thiệt hại bằng tiền ngay lập tức, nên quy định rõ nguyên tắc tính bồi thường gồm chi phí khắc phục sự cố, chi phí luật sư và lợi nhuận bị mất hợp lý.",
    "Hợp đồng dân sự thuần túy (NDA) không bị giới hạn trần phạt 8% như Luật Thương mại, nhưng nếu gắn với hoạt động thương mại thì nên tách rõ điều khoản phạt và điều khoản bồi thường thiệt hại."
  ],
  "pitfalls": [
    "Yêu cầu mọi tài liệu mật đều phải đóng dấu 'MẬT/CONFIDENTIAL' mới được bảo vệ, khiến những thông tin gửi qua email/chat bị lọt ra ngoài mà không kiện được.",
    "Quên quy định nghĩa vụ của Bên nhận đối với nhân viên hoặc nhà thầu phụ của chính họ khi tiếp cận thông tin mật.",
    "Không tách bạch thời hạn hiệu lực thỏa thuận và thời hạn bảo mật sau khi chấm dứt đàm phán."
  ],
  "checklist": [
    "Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA) chuẩn pháp luật Việt Nam.",
    "Định nghĩa Thông tin mật, các trường hợp ngoại lệ và nguyên tắc Need-to-know.",
    "Quy trình hoàn trả/tiêu hủy tài liệu mật và xác nhận bằng văn bản.",
    "Điều khoản không cam kết giao dịch, bảo lưu IP và chế tài bồi thường thiệt hại."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
