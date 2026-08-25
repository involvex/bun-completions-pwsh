<#
.SYNOPSIS
Expo CLI execution shim for PowerShell

.DESCRIPTION
Lets you type `expo ...` while executing through bunx, so PSCompletions'
expo completion pack (first-token trigger) activates on the same line.

.USAGE
. D:\repos\buncompletions\expocompletions.ps1

Requires: PSCompletions module with the expo completion linked
(see D:\repos\PSCompletions\completions\expo)
#>

function global:expo {
    bunx expo @args
}

if ($MyInvocation.InvocationName -ne '.') {
    Write-Host "Expo shim registered: expo -> bunx expo" -ForegroundColor Green
}
