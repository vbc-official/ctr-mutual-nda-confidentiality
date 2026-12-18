<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-mutual-nda-confidentiality.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-mutual-nda-confidentiality'
)

$ErrorActionPreference = 'Stop'
$SkillId = '114'
$SkillSlug = 'ctr-mutual-nda-confidentiality'
$RepoUrl = 'https://github.com/vbc-official/ctr-mutual-nda-confidentiality.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin hai Bên ký kết'; Detail = 'Tên pháp nhân, MST, địa chỉ, người đại diện theo pháp luật của cả Bên tiết lộ và Bên nhận.' },
    @{ Field = 'Mục đích tiết lộ thông tin'; Detail = 'Phạm vi dự án/giao dịch đang đàm phán (ví dụ: thẩm định hợp tác sản xuất, tích hợp API).' },
    @{ Field = 'Danh mục Thông tin mật'; Detail = 'Dữ liệu tài chính, mã nguồn, công thức, danh sách khách hàng, bảng giá, thông tin truyền miệng có xác nhận.' },
    @{ Field = 'Thời hạn bảo mật'; Detail = 'Thời hạn hiệu lực thỏa thuận và thời gian duy trì nghĩa vụ bảo mật sau khi chấm dứt (thường 02-05 năm, hoặc vô thời hạn với bí mật kinh doanh).' },
    @{ Field = 'Chế tài vi phạm'; Detail = 'Mức phạt vi phạm/bồi thường thiệt hại ấn định trước và quyền yêu cầu biện pháp khẩn cấp tạm thời.' }
)
$Checklist = @(
    'Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA) chuẩn pháp luật Việt Nam.',
    'Định nghĩa Thông tin mật, các trường hợp ngoại lệ và nguyên tắc Need-to-know.',
    'Quy trình hoàn trả/tiêu hủy tài liệu mật và xác nhận bằng văn bản.',
    'Điều khoản không cam kết giao dịch, bảo lưu IP và chế tài bồi thường thiệt hại.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Thỏa thuận bảo mật thông tin hai chiều (Mutual NDA)'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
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
