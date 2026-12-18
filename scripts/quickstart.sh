#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="009"
SKILL_SLUG="ent-equity-transfer-procedure"
REPO_URL="https://github.com/vbc-official/ent-equity-transfer-procedure.git"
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
  printf '  - %s: %s\n' "Thông tin Bên chuyển nhượng và Bên nhận" "CCCD/Giấy chứng nhận ĐKDN của bên bán và bên mua, quan hệ sở hữu hiện tại trong công ty."
  printf '  - %s: %s\n' "Giá trị và tỷ lệ chuyển nhượng" "Số vốn góp (hoặc số lượng cổ phần) chuyển nhượng, giá chuyển nhượng trên hợp đồng và hình thức thanh toán."
  printf '  - %s: %s\n' "Loại hình công ty hiện tại" "Công ty TNHH 1TV, TNHH 2TV hay Công ty Cổ phần (và có cổ đông là nhà đầu tư nước ngoài hay không)."
  printf '  - %s: %s\n' "Thời điểm thành lập công ty" "Kiểm tra xem Công ty Cổ phần có đang trong giai đoạn hạn chế chuyển nhượng 3 năm của cổ đông sáng lập hay không."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Thông báo chào bán phần vốn góp (đối với TNHH 2TV) hoặc Nghị quyết ĐHĐCĐ (nếu cổ đông sáng lập bán ra ngoài trong 3 năm)."
  printf '%s\n' "2. [ ] Hợp đồng chuyển nhượng vốn góp/cổ phần và Biên bản thanh lý xác nhận hoàn tất thanh toán."
  printf '%s\n' "3. [ ] Hướng dẫn kê khai thuế TNCN (tính thuế 20% hoặc 0,1%) và mẫu tờ khai tương ứng."
  printf '%s\n' "4. [ ] Bộ hồ sơ thay đổi đăng ký doanh nghiệp (nếu thuộc diện phải đăng ký) và cập nhật Sổ thành viên/cổ đông."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra quyền ưu tiên mua và điều kiện chuyển nhượng"
  printf '   - %s\n' "Với TNHH 2TV: Bên bán phải chào bán phần vốn góp đó cho các thành viên còn lại theo tỷ lệ tương ứng trong vòng 30 ngày trước khi bán cho người ngoài."
  printf '   - %s\n' "Với Công ty Cổ phần: Kiểm tra xem cổ phần có thuộc diện cổ phần phổ thông của cổ đông sáng lập trong 3 năm đầu (cần ĐHĐCĐ chấp thuận nếu bán cho người ngoài) hay không."
  printf '%s\n' "2. Ký kết Hợp đồng chuyển nhượng và thanh toán"
  printf '   - %s\n' "Soạn thảo và ký Hợp đồng chuyển nhượng phần vốn góp hoặc Hợp đồng chuyển nhượng cổ phần, kèm Biên bản thanh lý hợp đồng."
  printf '   - %s\n' "Thực hiện thanh toán qua chuyển khoản ngân hàng (đặc biệt lưu ý nếu có yếu tố tổ chức hoặc nhà đầu tư nước ngoài)."
  printf '%s\n' "3. Kê khai và nộp thuế chuyển nhượng vốn/chứng khoán"
  printf '   - %s\n' "Tính toán và nộp tờ khai thuế TNCN (Mẫu 04/CNV-TNCN) trong vòng 10 ngày kể từ ngày hợp đồng chuyển nhượng có hiệu lực (hoặc theo quy định kê khai thay)."
  printf '   - %s\n' "Lưu giữ chứng từ nộp thuế làm căn cứ chứng minh hoàn thành nghĩa vụ thuế."
  printf '%s\n' "4. Cập nhật Sổ nội bộ và nộp hồ sơ đăng ký thay đổi (nếu thuộc diện bắt buộc)"
  printf '   - %s\n' "Với TNHH 1TV (chuyển nhượng toàn bộ -> đổi chủ sở hữu) hoặc TNHH 2TV (thay đổi thành viên/tỷ lệ vốn): Nộp hồ sơ thay đổi nội dung ĐKDN trong 10 ngày."
  printf '   - %s\n' "Với Công ty Cổ phần: Cập nhật Sổ đăng ký cổ đông; chỉ thông báo với Phòng ĐKKD nếu thay đổi cổ đông là nhà đầu tư nước ngoài hoặc chuyển đổi loại hình."
  printf '%s\n' "5. Kiểm tra tác động chuyển đổi loại hình và UBO"
  printf '   - %s\n' "Kiểm tra xem việc chuyển nhượng có làm giảm số thành viên TNHH 2TV xuống còn 01 thành viên (phải chuyển sang TNHH 1TV) hay tăng lên quá 50 thành viên."
  printf '   - %s\n' "Rà soát và cập nhật lại thông tin Chủ sở hữu hưởng lợi (UBO) nếu việc chuyển nhượng làm thay đổi người nắm giữ từ 25% vốn/quyền biểu quyết trở lên."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thuế TNCN chuyển nhượng phần vốn góp (TNHH): Thuế = (Giá chuyển nhượng - Giá mua/vốn góp ban đầu - Chi phí hợp lý) x 20%."
  printf '  * %s\n' "Thuế TNCN chuyển nhượng cổ phần (Công ty Cổ phần): Thuế = Giá chuyển nhượng x 0,1% (tính trên từng lần chuyển nhượng, bất kể lãi hay lỗ)."
  printf '  * %s\n' "Thời hạn nộp hồ sơ khai thuế TNCN: Chậm nhất là ngày thứ 10 kể từ ngày hợp đồng chuyển nhượng có hiệu lực."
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
