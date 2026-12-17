<#
.SYNOPSIS
PowerShell runner for ai-workflow-automation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Template', 'Validate')]
    [string]$Mode = 'Info',
    [string]$Path = ''
)

$ErrorActionPreference = 'Stop'
$SkillSlug = 'ai-workflow-automation'
$Fields = @('goal', 'context', 'audience', 'outputFormat')

$SuggestedPrompts = @(
    'Doanh nghiệp có nhiều thao tác thủ công lặp đi lặp lại (nhập liệu hóa đơn, tổng hợp báo cáo, đồng bộ CRM - Kế toán, onboarding nhân sự/khách hàng) gây tốn thời gian và dễ sai sót',
    'Cần đánh giá xem quy trình nào nên tự động hóa trước dựa trên chi phí, tần suất và rủi ro (Automation ROI Scoring)',
    'Cần bản thiết kế kỹ thuật chi tiết theo mô hình Trigger - Condition - Action để triển khai trên n8n, Make, Zapier, Microsoft Power Automate hoặc Python script'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{ Slug = $SkillSlug; Title = 'AI Workflow Automation - Automate repetitive business workflows end-to-end | Tự động hóa các bước lặp lại trong công việc'; Fields = ($Fields -join ', ') } | Format-List
    }
    'Template' {
        $out = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($f in $Fields) { $tpl[$f] = '' }
        $tpl | ConvertTo-Json | Set-Content -Path $out -Encoding UTF8
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide -Path to JSON." }
        $obj = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @($Fields | Where-Object { [string]::IsNullOrWhiteSpace([string]$obj.$_) })
        [PSCustomObject]@{ Slug = $SkillSlug; Ready = ($missing.Count -eq 0); Missing = $missing } | ConvertTo-Json
    }
}
