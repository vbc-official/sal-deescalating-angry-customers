<#
.SYNOPSIS
PowerShell runner for standalone skill repository sal-deescalating-angry-customers.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sal-deescalating-angry-customers'
)

$ErrorActionPreference = 'Stop'
$SkillId = '370'
$SkillSlug = 'sal-deescalating-angry-customers'
$RepoUrl = 'https://github.com/vbc-official/sal-deescalating-angry-customers.git'

$RequiredInputs = @(
    @{ Field = 'Incident & Account History'; Detail = 'Exact timeline of what broke, prior tickets, ARR at risk, and upcoming renewal date.' },
    @{ Field = 'Root Cause Status'; Detail = 'Confirmed technical or operational cause and whether a fix or workaround exists.' },
    @{ Field = 'Make-Good Authority'; Detail = 'Pre-approved remedies (service credits, dedicated engineer hours, executive apology call).' },
    @{ Field = 'Escalation Owner'; Detail = 'Single accountable leader (Support Lead, VP CS) authorized to commit to next steps.' }
)
$Checklist = @(
    'HEAR de-escalation call script and written response template.',
    'Pre-approved make-good and service-credit authority matrix.',
    'Customer-facing Root Cause Analysis (RCA) template.',
    '14-day post-escalation recovery check-in logged in CRM.'
)

$WorkflowSteps = @(
    @{ Step = 'Pause, Listen, and Acknowledge Impact (HEAR Method)'; Actions = @('Let the customer vent uninterrupted on a call or read their full message without getting defensive.', 'Acknowledge the specific business impact (''I understand this outage halted your payroll run and put you in a tough spot with your leadership'').') },
    @{ Step = 'Own the Issue Without Excuses'; Actions = @('Apologize sincerely and directly for the failure without blaming ''engineering'', ''AWS'', or user error.', 'Move high-heat email threads to a live phone/video call within 2 hours whenever possible.') },
    @{ Step = 'Present a Concrete, Time-Bound Action Plan'; Actions = @('State clearly what is happening right now, who owns it, and the exact time of the next update.', 'Offer an immediate interim workaround if the permanent root fix requires more than 24 hours.') },
    @{ Step = 'Deliver Make-Good Remediation When Warranted'; Actions = @('Proactively apply contractual SLA credits, temporary extra capacity, or dedicated onboarding support for severe misses.', 'Deliver a blameless Root Cause Analysis (RCA) summary explaining what changed to prevent recurrence.') },
    @{ Step = 'Follow Through and Verify Restored Trust'; Actions = @('Hit every single promised update timestamp, even if the update is ''investigation is ongoing at step X''.', 'Conduct a 14-day post-incident check-in to confirm stability and capture lessons learned internally.') }
)
$Rules = @(
    'HEAR De-Escalation Sequence: Hear fully -> Empathize with business impact -> Apologize & Own -> Resolve with timed next steps.',
    'Channel Shift Rule: If an email thread exceeds 2 angry back-and-forth replies, escalate to a live call immediately.',
    'Update Reliability Rule: Never miss a promised check-in time; set reminders 15 minutes prior.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'De-Escalating Frustrated Customers and Turning Saves into Loyalty'
            Category = 'Sales, CRM & Customer Success'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
