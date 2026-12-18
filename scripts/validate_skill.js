#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
