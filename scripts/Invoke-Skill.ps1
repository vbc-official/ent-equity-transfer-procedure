<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-equity-transfer-procedure.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-equity-transfer-procedure'
)

$ErrorActionPreference = 'Stop'
$SkillId = '009'
$SkillSlug = 'ent-equity-transfer-procedure'
$RepoUrl = 'https://github.com/vbc-official/ent-equity-transfer-procedure.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin Bên chuyển nhượng và Bên nhận'; Detail = 'CCCD/Giấy chứng nhận ĐKDN của bên bán và bên mua, quan hệ sở hữu hiện tại trong công ty.' },
    @{ Field = 'Giá trị và tỷ lệ chuyển nhượng'; Detail = 'Số vốn góp (hoặc số lượng cổ phần) chuyển nhượng, giá chuyển nhượng trên hợp đồng và hình thức thanh toán.' },
    @{ Field = 'Loại hình công ty hiện tại'; Detail = 'Công ty TNHH 1TV, TNHH 2TV hay Công ty Cổ phần (và có cổ đông là nhà đầu tư nước ngoài hay không).' },
    @{ Field = 'Thời điểm thành lập công ty'; Detail = 'Kiểm tra xem Công ty Cổ phần có đang trong giai đoạn hạn chế chuyển nhượng 3 năm của cổ đông sáng lập hay không.' }
)
$Checklist = @(
    'Thông báo chào bán phần vốn góp (đối với TNHH 2TV) hoặc Nghị quyết ĐHĐCĐ (nếu cổ đông sáng lập bán ra ngoài trong 3 năm).',
    'Hợp đồng chuyển nhượng vốn góp/cổ phần và Biên bản thanh lý xác nhận hoàn tất thanh toán.',
    'Hướng dẫn kê khai thuế TNCN (tính thuế 20% hoặc 0,1%) và mẫu tờ khai tương ứng.',
    'Bộ hồ sơ thay đổi đăng ký doanh nghiệp (nếu thuộc diện phải đăng ký) và cập nhật Sổ thành viên/cổ đông.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chuyển nhượng phần vốn góp và cổ phần nội bộ'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
