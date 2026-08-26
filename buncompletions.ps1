<#
.SYNOPSIS
Bun PowerShell Tab Completion

.DESCRIPTION
Provides tab completion for the Bun JavaScript runtime and package manager.
Uses bun's native completion support and falls back to static completion data.
Also defines a global 'br' shortcut for 'bun run' with full tab completion.

.USAGE
. D:\repos\buncompletions\buncompletions.ps1
#>

$script:BunCompletionData = @{
    SubCommands = @('run', 'test', 'x', 'repl', 'exec', 'install', 'add', 'remove', 'update', 'audit', 'outdated', 'link', 'unlink', 'publish', 'patch', 'pm', 'info', 'why', 'build', 'init', 'create', 'upgrade', 'feedback')
    GlobalLongOptions = @(
        '--watch', '--hot', '--no-clear-screen', '--smol', '--preload', '--require', '--import',
        '--inspect', '--inspect-wait', '--inspect-brk', '--cpu-prof', '--cpu-prof-name',
        '--cpu-prof-dir', '--cpu-prof-md', '--cpu-prof-interval', '--heap-prof', '--heap-prof-name',
        '--heap-prof-dir', '--heap-prof-md', '--if-present', '--no-install', '--install',
        '--prefer-offline', '--prefer-latest', '--port', '--conditions', '--fetch-preconnect',
        '--experimental-http2-fetch', '--experimental-http3-fetch', '--max-http-header-size',
        '--dns-result-order', '--expose-gc', '--no-deprecation', '--throw-deprecation', '--title',
        '--zero-fill-buffers', '--use-system-ca', '--use-openssl-ca', '--use-bundled-ca',
        '--redis-preconnect', '--sql-preconnect', '--no-addons', '--unhandled-rejections',
        '--console-depth', '--user-agent', '--cron-title', '--cron-period', '--silent',
        '--elide-lines', '--version', '--revision', '--filter', '--bun', '--no-orphans',
        '--shell', '--workspaces', '--parallel', '--sequential', '--no-exit-on-error',
        '--env-file', '--no-env-file', '--cwd', '--config', '--help'
    )
    GlobalShortOptions = @('-r', '-i', '-e', '-p', '-v', '-F', '-b', '-c', '-h')
    AddOptions = @('--development', '--optional', '--peer', '-d')
    CreateOptions = @('--force', '--no-install', '--no-git', '--verbose', '--no-package-json', '--open')
    RunOptions = @('--watch', '--hot', '--no-clear-screen', '--smol', '--preload', '--inspect',
                   '--inspect-wait', '--inspect-brk', '--bun', '--cwd', '--env-file', '--no-env-file',
                   '--filter', '--parallel', '--sequential', '--no-exit-on-error', '--help', '-h')
    PmOptions = @('bin', 'ls', 'cache', 'hash', 'hash-print', 'hash-string')
}

function __bun_debug {
    if ($env:BUN_COMP_DEBUG) {
        "$args" | Out-File -Append -FilePath "$env:TMP\bun_comp_debug.log"
    }
}

filter __bun_escapeStringWithSpecialChars {
    $_ -replace '\s|#|@|\$|;|,|''|\{|\}|\(|\)|"|`|\||<|>|&','`$&'
}

function Get-BunSubCommands {
    return $script:BunCompletionData.SubCommands
}

function Get-BunOptions {
    param([string]$WordToComplete)
    $options = $script:BunCompletionData.GlobalLongOptions + $script:BunCompletionData.GlobalShortOptions
    return $options | Where-Object { $_ -like "$WordToComplete*" }
}

function Get-PackageScripts {
    param([string]$WorkingDir)
    $scripts = @()
    $packageJsonPath = Join-Path $WorkingDir 'package.json'
    if (Test-Path $packageJsonPath) {
        try {
            $packageJson = Get-Content $packageJsonPath -Raw | ConvertFrom-Json
            if ($packageJson.PSObject.Properties.Name -contains 'scripts') {
                $scripts = @($packageJson.scripts.PSObject.Properties | ForEach-Object { $_.Name })
            }
        } catch { }
    }
    return $scripts
}

function global:br {
    bun run @args
}

function global:Register-BunCompletions {
    $completer = {
        param(
            $WordToComplete,
            $CommandAst,
            $CursorPosition
        )

        # Get the current command line
        # Use extent text instead of value so bare tokens like '--' are kept
        $Command = $CommandAst.CommandElements | ForEach-Object { $_.Extent.Text } | Where-Object { $_ }
        $CommandLine = $Command -join ' '

        # Truncate to cursor position
        if ($CommandLine.Length -gt $CursorPosition) {
            $CommandLine = $CommandLine.Substring(0, $CursorPosition)
        }

        __bun_debug "WordToComplete: $WordToComplete CommandLine: $CommandLine"

        # Parse the command words
        $Words = $CommandLine.Split(' ', [StringSplitOptions]::RemoveEmptyEntries)
        $WordCount = $Words.Count

        __bun_debug "Words count: $WordCount Words: $($Words -join ',')"

        # Determine context ('br' is an alias for 'bun run')
        $Head = $Words[0]
        $IsBrShortcut = ($Head -eq 'br')
        $SubCommand = ''
        $IsOption = $WordToComplete.StartsWith('-')

        if ($WordCount -eq 0) {
            # Nothing typed yet
            return
        }
        elseif ($WordCount -eq 1) {
            if (-not $IsOption) {
                if ($IsBrShortcut) {
                    # Just "br" - behave like "bun run": complete package.json scripts
                    $completions = Get-PackageScripts -WorkingDir $PWD.Path | Where-Object { $_ -like "$WordToComplete*" }
                    foreach ($c in $completions) {
                        [System.Management.Automation.CompletionResult]::new(
                            ($c | __bun_escapeStringWithSpecialChars) + ' ',
                            $c,
                            'ParameterValue',
                            "package.json script"
                        )
                    }
                }
                else {
                    # Just "bun" - show subcommands
                    $completions = Get-BunSubCommands | Where-Object { $_ -like "$WordToComplete*" }
                    foreach ($c in $completions) {
                        [System.Management.Automation.CompletionResult]::new(
                            ($c | __bun_escapeStringWithSpecialChars) + ' ',
                            $c,
                            'ParameterValue',
                            "Bun subcommand"
                        )
                    }
                }
            }
            return
        }
        else {
            $SubCommand = if ($IsBrShortcut) { 'run' } else { $Words[1] }
        }

        # Get working directory for script completion
        $cwd = $PWD.Path
        $cwdIndex = $Words.IndexOf('--cwd')
        if ($cwdIndex -ge 0 -and $cwdIndex + 1 -lt $Words.Count) {
            $cwd = $Words[$cwdIndex + 1]
        }

        __bun_debug "SubCommand: $SubCommand IsOption: $IsOption"

        # Handle based on subcommand
        $completions = @()

        switch ($SubCommand) {
            'run' {
                if ($IsOption) {
                    $completions = $script:BunCompletionData.RunOptions | Where-Object { $_ -like "$WordToComplete*" }
                } else {
                    $completions = Get-PackageScripts -WorkingDir $cwd | Where-Object { $_ -like "$WordToComplete*" }
                }
            }
            'create' {
                $completions = $script:BunCompletionData.CreateOptions | Where-Object { $_ -like "$WordToComplete*" }
                # Also suggest templates
                $templates = @('next', 'react', 'elysia', 'hono', 'fastify', 'nuxt', 'sveltekit', 'remix', 'astro', 'tanstack-start')
                $completions += $templates | Where-Object { $_ -like "$WordToComplete*" }
            }
            'add' {
                $completions = $script:BunCompletionData.AddOptions + ($script:BunCompletionData.GlobalLongOptions | Where-Object { $_ -like "$WordToComplete*" })
            }
            'pm' {
                if ($IsOption) {
                    $completions = $script:BunCompletionData.GlobalLongOptions | Where-Object { $_ -like "$WordToComplete*" }
                } else {
                    $completions = $script:BunCompletionData.PmOptions | Where-Object { $_ -like "$WordToComplete*" }
                }
            }
            'install' {
                $completions = $script:BunCompletionData.GlobalLongOptions | Where-Object { $_ -like "$WordToComplete*" }
            }
            'remove' {
                $completions = $script:BunCompletionData.GlobalLongOptions | Where-Object { $_ -like "$WordToComplete*" }
            }
            'build' {
                $completions = $script:BunCompletionData.GlobalLongOptions | Where-Object { $_ -like "$WordToComplete*" }
            }
            default {
                # Global options or subcommands
                if ($IsOption) {
                    $completions = $script:BunCompletionData.GlobalLongOptions + $script:BunCompletionData.GlobalShortOptions | Where-Object { $_ -like "$WordToComplete*" }
                } else {
                    $completions = Get-BunSubCommands | Where-Object { $_ -like "$WordToComplete*" }
                }
            }
        }

        __bun_debug "Completions count: $($completions.Count)"

        # Get the current mode
        $Mode = (Get-PSReadLineKeyHandler | Where-Object { $_.Key -eq "Tab" }).Function
        __bun_debug "Mode: $Mode"

        $Space = " "
        foreach ($comp in $completions) {
            $Tooltip = "Bun option"
            if ($SubCommand -eq 'run' -and -not $IsOption) {
                $Tooltip = "package.json script"
            }

            switch ($Mode) {
                "Complete" {
                    [System.Management.Automation.CompletionResult]::new(
                        ($comp | __bun_escapeStringWithSpecialChars) + $Space,
                        $comp,
                        'ParameterValue',
                        $Tooltip
                    )
                }
                "MenuComplete" {
                    [System.Management.Automation.CompletionResult]::new(
                        ($comp | __bun_escapeStringWithSpecialChars) + $Space,
                        $comp,
                        'ParameterValue',
                        $Tooltip
                    )
                }
                default {
                    [System.Management.Automation.CompletionResult]::new(
                        ($comp | __bun_escapeStringWithSpecialChars),
                        $comp,
                        'ParameterValue',
                        $Tooltip
                    )
                }
            }
        }
    }

    Register-ArgumentCompleter -CommandName 'bun', 'br' -ScriptBlock $completer

    Write-Host "Bun completions registered." -ForegroundColor Green
}

if ($MyInvocation.InvocationName -ne '.') {
    Register-BunCompletions
}