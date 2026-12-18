#!/usr/bin/env python3
"""Python runner and input validator for ent-equity-transfer-procedure."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "009",
  "slug": "ent-equity-transfer-procedure",
  "title": "Chuyển nhượng phần vốn góp và cổ phần nội bộ",
  "description": "Hướng dẫn quy trình chuyển nhượng phần vốn góp trong Công ty TNHH và chuyển nhượng cổ phần trong Công ty Cổ phần, bao gồm quyền ưu tiên mua trước, hợp đồng chuyển nhượng, kê khai thuế TNCN/TNDN và cập nhật ĐKKD.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin Bên chuyển nhượng và Bên nhận",
      "detail": "CCCD/Giấy chứng nhận ĐKDN của bên bán và bên mua, quan hệ sở hữu hiện tại trong công ty."
    },
    {
      "field": "Giá trị và tỷ lệ chuyển nhượng",
      "detail": "Số vốn góp (hoặc số lượng cổ phần) chuyển nhượng, giá chuyển nhượng trên hợp đồng và hình thức thanh toán."
    },
    {
      "field": "Loại hình công ty hiện tại",
      "detail": "Công ty TNHH 1TV, TNHH 2TV hay Công ty Cổ phần (và có cổ đông là nhà đầu tư nước ngoài hay không)."
    },
    {
      "field": "Thời điểm thành lập công ty",
      "detail": "Kiểm tra xem Công ty Cổ phần có đang trong giai đoạn hạn chế chuyển nhượng 3 năm của cổ đông sáng lập hay không."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra quyền ưu tiên mua và điều kiện chuyển nhượng",
      "actions": [
        "Với TNHH 2TV: Bên bán phải chào bán phần vốn góp đó cho các thành viên còn lại theo tỷ lệ tương ứng trong vòng 30 ngày trước khi bán cho người ngoài.",
        "Với Công ty Cổ phần: Kiểm tra xem cổ phần có thuộc diện cổ phần phổ thông của cổ đông sáng lập trong 3 năm đầu (cần ĐHĐCĐ chấp thuận nếu bán cho người ngoài) hay không."
      ]
    },
    {
      "stepTitle": "Ký kết Hợp đồng chuyển nhượng và thanh toán",
      "actions": [
        "Soạn thảo và ký Hợp đồng chuyển nhượng phần vốn góp hoặc Hợp đồng chuyển nhượng cổ phần, kèm Biên bản thanh lý hợp đồng.",
        "Thực hiện thanh toán qua chuyển khoản ngân hàng (đặc biệt lưu ý nếu có yếu tố tổ chức hoặc nhà đầu tư nước ngoài)."
      ]
    },
    {
      "stepTitle": "Kê khai và nộp thuế chuyển nhượng vốn/chứng khoán",
      "actions": [
        "Tính toán và nộp tờ khai thuế TNCN (Mẫu 04/CNV-TNCN) trong vòng 10 ngày kể từ ngày hợp đồng chuyển nhượng có hiệu lực (hoặc theo quy định kê khai thay).",
        "Lưu giữ chứng từ nộp thuế làm căn cứ chứng minh hoàn thành nghĩa vụ thuế."
      ]
    },
    {
      "stepTitle": "Cập nhật Sổ nội bộ và nộp hồ sơ đăng ký thay đổi (nếu thuộc diện bắt buộc)",
      "actions": [
        "Với TNHH 1TV (chuyển nhượng toàn bộ -> đổi chủ sở hữu) hoặc TNHH 2TV (thay đổi thành viên/tỷ lệ vốn): Nộp hồ sơ thay đổi nội dung ĐKDN trong 10 ngày.",
        "Với Công ty Cổ phần: Cập nhật Sổ đăng ký cổ đông; chỉ thông báo với Phòng ĐKKD nếu thay đổi cổ đông là nhà đầu tư nước ngoài hoặc chuyển đổi loại hình."
      ]
    },
    {
      "stepTitle": "Kiểm tra tác động chuyển đổi loại hình và UBO",
      "actions": [
        "Kiểm tra xem việc chuyển nhượng có làm giảm số thành viên TNHH 2TV xuống còn 01 thành viên (phải chuyển sang TNHH 1TV) hay tăng lên quá 50 thành viên.",
        "Rà soát và cập nhật lại thông tin Chủ sở hữu hưởng lợi (UBO) nếu việc chuyển nhượng làm thay đổi người nắm giữ từ 25% vốn/quyền biểu quyết trở lên."
      ]
    }
  ],
  "rules": [
    "Thuế TNCN chuyển nhượng phần vốn góp (TNHH): Thuế = (Giá chuyển nhượng - Giá mua/vốn góp ban đầu - Chi phí hợp lý) x 20%.",
    "Thuế TNCN chuyển nhượng cổ phần (Công ty Cổ phần): Thuế = Giá chuyển nhượng x 0,1% (tính trên từng lần chuyển nhượng, bất kể lãi hay lỗ).",
    "Thời hạn nộp hồ sơ khai thuế TNCN: Chậm nhất là ngày thứ 10 kể từ ngày hợp đồng chuyển nhượng có hiệu lực."
  ],
  "pitfalls": [
    "Bán vốn góp TNHH 2TV cho người ngoài mà không làm thông báo chào bán 30 ngày cho các thành viên hiện hữu dẫn đến giao dịch có nguy cơ bị tuyên vô hiệu.",
    "Quên kê khai và nộp thuế TNCN 0,1% khi chuyển nhượng cổ phần (kể cả khi bán bằng mệnh giá không có lãi vẫn phải khai nộp 0,1%).",
    "Chuyển nhượng phần vốn góp làm công ty TNHH 2TV chỉ còn 1 thành viên nhưng chỉ nộp hồ sơ thay đổi thành viên mà quên làm thủ tục chuyển đổi loại hình sang TNHH 1TV."
  ],
  "checklist": [
    "Thông báo chào bán phần vốn góp (đối với TNHH 2TV) hoặc Nghị quyết ĐHĐCĐ (nếu cổ đông sáng lập bán ra ngoài trong 3 năm).",
    "Hợp đồng chuyển nhượng vốn góp/cổ phần và Biên bản thanh lý xác nhận hoàn tất thanh toán.",
    "Hướng dẫn kê khai thuế TNCN (tính thuế 20% hoặc 0,1%) và mẫu tờ khai tương ứng.",
    "Bộ hồ sơ thay đổi đăng ký doanh nghiệp (nếu thuộc diện phải đăng ký) và cập nhật Sổ thành viên/cổ đông."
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
