<#
.SYNOPSIS
Bun PowerShell Tab Completion

.DESCRIPTION
Provides tab completion for the Bun JavaScript runtime and package manager.
Completion data is static and reflects Bun 1.4.x (checked against 1.4.6-canary).
Also defines a global 'br' shortcut for 'bun run' with full tab completion.

.USAGE
. D:\repos\buncompletions\buncompletions.ps1
#>

# Flag sets shared by several package-manager subcommands.
$__bunInstallOptions = @(
    '--config', '-c', '--yarn', '-y', '--production', '-p', '--no-save', '--save',
    '--ca', '--cafile', '--dry-run', '--frozen-lockfile', '--force', '-f',
    '--cache-dir', '--no-cache', '--silent', '--quiet', '--verbose', '--no-progress',
    '--no-summary', '--no-verify', '--ignore-scripts', '--trust', '--global', '-g',
    '--cwd', '--backend', '--registry', '--concurrent-scripts', '--network-concurrency',
    '--save-text-lockfile', '--omit', '--lockfile-only', '--linker', '--env-file',
    '--no-env-file', '--filter', '-F', '--offline', '--prefer-offline',
    '--minimum-release-age', '--minimum-release-age-excludes', '--cpu', '--os',
    '--libc', '--use-system-ca', '--use-openssl-ca', '--use-bundled-ca',
    '--prod', '--dev', '-d', '--optional', '--peer', '--save-prod',
    '--exact', '-E', '--analyze', '-a', '--only-missing', '--catalog',
    '--help', '-h'
)

# Flag sets shared by 'bun build' and 'bun compile'.
$__bunBuildOptions = @(
    '--production', '--compile', '--compile-exec-argv', '--bytecode-order',
    '--compile-jit-policy', '--compile-autoload-dotenv', '--no-compile-autoload-dotenv',
    '--compile-autoload-bunfig', '--no-compile-autoload-bunfig',
    '--compile-autoload-tsconfig', '--no-compile-autoload-tsconfig',
    '--compile-autoload-package-json', '--no-compile-autoload-package-json',
    '--compile-executable-path', '--asset', '--aot', '--explain', '--aot-huge-heap',
    '--no-compile-function-source', '--compile-in-place', '--trim', '--trim-locales',
    '--obfuscate', '--compile-inspector', '--aot-allow-code-from-disk', '--aot-harden',
    '--disallow-code-generation-from-strings', '--aot-order', '--aot-record-order',
    '--bytecode', '--bytecode-depth', '--no-optimize-bytecode', '--watch',
    '--no-clear-screen', '--target', '--outdir', '--outfile', '--metafile',
    '--metafile-md', '--sourcemap', '--banner', '--footer', '--format', '--root',
    '--splitting', '--no-split-require', '--no-module-preload', '--min-chunk-size',
    '--public-path', '--external', '-e', '--allow-unresolved', '--reject-unresolved',
    '--packages', '--entry-naming', '--chunk-naming', '--asset-naming',
    '--react-fast-refresh', '--react-compiler', '--no-bundle', '--check', '--dts',
    '--emit-dce-annotations', '--no-deprecated-namespace-object-setters', '--minify',
    '--minify-syntax', '--minify-whitespace', '--minify-identifiers', '--keep-names',
    '--css-chunking', '--conditions', '--app', '--env', '--windows-hide-console',
    '--windows-icon', '--windows-title', '--windows-publisher', '--windows-version',
    '--windows-description', '--windows-copyright', '--debug-dump-server-files',
    '--debug-no-minify', '--main-fields', '--preserve-symlinks',
    '--preserve-symlinks-main', '--extension-order', '--tsconfig-override', '--define',
    '-d', '--drop', '--feature', '--loader', '-l', '--no-macros', '--jsx-factory',
    '--jsx-fragment', '--jsx-import-source', '--jsx-runtime', '--jsx-side-effects',
    '--ignore-dce-annotations', '--help', '-h'
)

$script:BunCompletionData = @{
    SubCommands = @('run', 'test', 'check', 'lint', 'fmt', 'x', 'repl', 'exec', 'install',
                    'add', 'remove', 'update', 'audit', 'dedupe', 'prune', 'outdated',
                    'link', 'unlink', 'publish', 'patch', 'pm', 'info', 'why', 'build',
                    'compile', 'init', 'create', 'upgrade')

    # Aliases accepted by `bun <alias>` (bunx is a separate executable, not a bun subcommand).
    Aliases = @{ 'i' = 'install'; 'a' = 'add'; 'rm' = 'remove'; 'r' = 'remove'; 'c' = 'create' }

    GlobalLongOptions = @(
        '--watch', '--watch-kill-signal', '--hot', '--no-clear-screen', '--check',
        '--aot', '--aot-allow-code-from-disk', '--smol', '--interactive', '--preload',
        '--require', '--import', '--inspect', '--inspect-wait', '--inspect-brk',
        '--cpu-prof', '--cpu-prof-name', '--cpu-prof-dir', '--cpu-prof-md',
        '--cpu-prof-interval', '--heap-prof', '--heap-prof-name', '--heap-prof-dir',
        '--heap-prof-md', '--heap-prof-interval', '--if-present', '--no-install',
        '--install', '--prefer-offline', '--prefer-latest', '--port', '--conditions',
        '--fetch-preconnect', '--experimental-http2-fetch', '--experimental-http3-fetch',
        '--max-http-header-size', '--insecure-http-parser', '--dns-result-order',
        '--experimental-stream-iter', '--expose-gc', '--no-deprecation',
        '--throw-deprecation', '--no-warnings', '--trace-warnings', '--trace-deprecation',
        '--pending-deprecation', '--redirect-warnings', '--disable-warning', '--title',
        '--zero-fill-buffers', '--tls-min-v1.0', '--tls-min-v1.1', '--tls-min-v1.2',
        '--tls-min-v1.3', '--tls-max-v1.2', '--tls-max-v1.3', '--redis-preconnect',
        '--sql-preconnect', '--no-addons', '--no-ffi-cc', '--unhandled-rejections',
        '--console-depth', '--user-agent', '--cron-title', '--cron-period', '--silent',
        '--elide-lines', '--version', '--revision', '--filter', '--bun', '--no-orphans',
        '--shell', '--workspaces', '--parallel', '--sequential', '--no-exit-on-error',
        '--main-fields', '--preserve-symlinks', '--preserve-symlinks-main',
        '--extension-order', '--tsconfig-override', '--define', '--drop', '--feature',
        '--loader', '--eval', '--print', '--no-macros', '--jsx-factory', '--jsx-fragment',
        '--jsx-import-source', '--jsx-runtime', '--jsx-side-effects',
        '--ignore-dce-annotations', '--env-file', '--no-env-file', '--cwd', '--config',
        '--use-system-ca', '--use-openssl-ca', '--use-bundled-ca', '--help'
    )

    GlobalShortOptions = @('-r', '-i', '-e', '-p', '-v', '-F', '-b', '-c', '-d', '-l', '-h')

    RunOptions = @(
        '--watch', '--watch-kill-signal', '--hot', '--no-clear-screen', '--check',
        '--aot', '--aot-allow-code-from-disk', '--smol', '--interactive', '--preload',
        '--require', '--import', '--inspect', '--inspect-wait', '--inspect-brk',
        '--if-present', '--no-install', '--install', '--prefer-offline', '--prefer-latest',
        '--port', '--conditions', '--env-file', '--no-env-file', '--cwd', '--config',
        '--filter', '-F', '--bun', '-b', '--shell', '--workspaces', '--parallel',
        '--sequential', '--no-exit-on-error', '--no-orphans', '--silent', '--define',
        '-d', '--drop', '--feature', '--loader', '-l', '--no-macros', '--help', '-h',
        '-r', '-e', '-p', '-i', '--eval', '--print'
    )

    TestOptions = @(
        '--check', '--aot', '--no-orphans', '--timeout', '--update-snapshots', '-u',
        '--rerun-each', '--retry', '--todo', '--only', '--pass-with-no-tests',
        '--concurrent', '--randomize', '--seed', '--coverage', '--coverage-reporter',
        '--coverage-dir', '--bail', '--test-name-pattern', '-t', '--reporter',
        '--reporter-outfile', '--reporter-junit-suites', '--dots', '--only-failures',
        '--max-concurrency', '--path-ignore-patterns', '--changed', '--isolate',
        '--no-isolate', '--parallel', '--parallel-delay', '--test-worker', '--files-from',
        '--shard', '--timings', '--update-timings', '--environment', '--globals',
        '--react-compiler', '--no-compile-function-source', '--watch', '--hot',
        '--preload', '--inspect', '--cwd', '--env-file', '--no-env-file', '--help', '-h'
    )

    CheckOptions = @(
        '--project', '-p', '--pretty', '--build', '-b', '--no-pretty', '--all',
        '--threads', '--no-follow-imports', '--timing', '--aot', '--explain',
        '--define', '--cwd', '--no-script', '--strict', '--target', '--module',
        '--lib', '--jsx', '--skipLibCheck', '--noEmit', '--noUncheckedIndexedAccess',
        '--allowJs', '--checkJs', '--esModuleInterop', '--types', '--help', '-h'
    )

    LintOptions = @(
        '--fix', '--fix-suggestions', '--fix-dangerously', '--fix-dry-run', '--staged',
        '--changed', '--rule', '--rules', '--explain', '--type-aware', '--quiet',
        '--max-warnings', '--init', '--doctor', '--no-script', '--no-ignore',
        '--ignore-pattern', '--format', '-f', '--output-file', '-o', '--print-config',
        '--cwd', '--help', '-h'
    )

    FmtOptions = @(
        '--check', '-c', '--list-different', '-l', '--staged', '--changed',
        '--stdin-filepath', '--print-width', '--tab-width', '--use-tabs', '--no-semi',
        '--single-quote', '--trailing-comma', '--sort-imports', '--sort-tailwindcss',
        '--sort-package-json', '--jsdoc', '--svelte', '--ignore-pattern', '--init',
        '--doctor', '--no-script', '--cwd', '--help', '-h'
    )

    XOptions = @(
        '--bun', '--package', '-p', '--no-install', '--cwd', '--env-file',
        '--minimum-release-age', '--registry', '--ca', '--cafile', '--use-system-ca',
        '--use-openssl-ca', '--use-bundled-ca', '--trust', '--ignore-scripts',
        '--verbose', '--silent', '--help', '-h'
    )

    InitOptions = @('--help', '--yes', '-y', '--minimal', '-m', '--react', '-r',
                    '--react=tailwind', '--react=shadcn', '--use-system-ca',
                    '--use-openssl-ca', '--use-bundled-ca')

    CreateOptions = @('--force', '--no-install', '--no-git', '--verbose',
                      '--no-package-json', '--open', '--help')
    Templates = @('next', 'react', 'elysia', 'hono', 'fastify', 'nuxt', 'sveltekit',
                  'remix', 'astro', 'tanstack-start')

    # The shared base includes all install/add flags; command-specific arrays add their own.
    InstallOptions = $__bunInstallOptions
    AddOptions = $__bunInstallOptions
    RemoveOptions = $__bunInstallOptions
    UpdateOptions = $__bunInstallOptions + @('--latest', '-L', '--interactive', '-i',
                                        '--recursive', '-r', '--no-optional', '--depth')
    AuditOptions = @('--json', '--audit-level', '--ignore', '--production', '-p', '--prod',
                     '--omit', '--cwd', '--help', '-h', '--dry-run', '--latest', '-L')
    DedupeOptions = @('--check', '--dry-run', '--frozen-lockfile', '--linker',
                      '--lockfile-only', '--silent', '--cwd', '--help', '-h')
    PruneOptions = @('--production', '-p', '--prod', '--omit', '--dry-run', '--check',
                     '--os', '--cpu', '--libc', '--linker', '--filter', '-F', '--silent',
                     '--cwd', '--help', '-h')
    OutdatedOptions = $__bunInstallOptions + @('--recursive', '-r')
    PublishOptions = $__bunInstallOptions + @('--access', '--tag', '--otp', '--auth-type',
                                         '--gzip-level', '--tolerate-republish',
                                         '--recursive', '-r')
    PatchOptions = $__bunInstallOptions + @('--commit', '--patches-dir')
    InfoOptions = $__bunInstallOptions + @('--json')
    WhyOptions = $__bunInstallOptions + @('--depth', '--top')

    BuildOptions = $__bunBuildOptions
    CompileOptions = $__bunBuildOptions + @('--library', '--no-aot', '--no-script')

    PmSubCommands = @('scan', 'pack', 'bin', 'ls', 'why', 'diff', 'licenses', 'whoami',
                      'view', 'version', 'pkg', 'hash', 'hash-string', 'hash-print',
                      'cache', 'fetch', 'migrate', 'untrusted', 'trust',
                      'default-trusted')
    PmNested = @{
        'cache' = @('rm', 'prune', 'pack', 'unpack')
        'pkg'   = @('get', 'set', 'delete', 'fix')
        'pack'  = @('--dry-run', '--destination', '--filename', '--ignore-scripts',
                    '--gzip-level', '--quiet')
        'ls'    = @('--all', '--trusted', '--prod', '-g')
        'diff'  = @('--stat', '--name-only', '-U', '--json')
        'licenses' = @('--json', '--prod', '--dev', '--long', '--filter')
        'trust' = @('--all', '--dry-run')
    }

    OptionToolTips = @{
        'run' = 'bun run option'; 'test' = 'bun test option';
        'check' = 'bun check option'; 'lint' = 'bun lint option';
        'fmt' = 'bun fmt option'; 'x' = 'bunx option';
        'install' = 'bun install option'; 'add' = 'bun add option';
        'remove' = 'bun remove option'; 'update' = 'bun update option';
        'audit' = 'bun audit option'; 'dedupe' = 'bun dedupe option';
        'prune' = 'bun prune option'; 'outdated' = 'bun outdated option';
        'link' = 'bun link option'; 'unlink' = 'bun unlink option';
        'publish' = 'bun publish option'; 'patch' = 'bun patch option';
        'info' = 'bun info option'; 'why' = 'bun why option';
        'build' = 'bun build option'; 'compile' = 'bun compile option';
        'init' = 'bun init option'; 'create' = 'bun create option';
        'pm' = 'bun pm option'; 'repl' = 'bun repl option';
        'exec' = 'bun exec option'; 'upgrade' = 'bun upgrade option'
    }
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

function Resolve-BunSubCommand {
    param([string]$Name)
    $aliases = $script:BunCompletionData.Aliases
    if ($aliases.ContainsKey($Name)) { return $aliases[$Name] }
    return $Name
}

function Get-BunOptionsFor {
    param([string]$Name, [string]$WordToComplete = '')

    $data = $script:BunCompletionData
    $name = Resolve-BunSubCommand -Name $Name
    $options = switch ($name) {
        'run'       { $data.RunOptions }
        'test'      { $data.TestOptions }
        'check'     { $data.CheckOptions }
        'lint'      { $data.LintOptions }
        'fmt'       { $data.FmtOptions }
        'x'         { $data.XOptions }
        'init'      { $data.InitOptions }
        'create'    { $data.CreateOptions }
        'install'   { $data.InstallOptions }
        'add'       { $data.AddOptions }
        'remove'    { $data.RemoveOptions }
        'update'    { $data.UpdateOptions }
        'audit'     { $data.AuditOptions }
        'dedupe'    { $data.DedupeOptions }
        'prune'     { $data.PruneOptions }
        'outdated'  { $data.OutdatedOptions }
        'link'      { $data.InstallOptions }
        'unlink'    { $data.InstallOptions }
        'publish'   { $data.PublishOptions }
        'patch'     { $data.PatchOptions }
        'info'      { $data.InfoOptions }
        'why'       { $data.WhyOptions }
        'build'     { $data.BuildOptions }
        'compile'   { $data.CompileOptions }
        'pm'        { $data.GlobalLongOptions + $data.GlobalShortOptions }
        default     { $data.GlobalLongOptions + $data.GlobalShortOptions }
    }
    $pattern = [System.Management.Automation.WildcardPattern]::Escape([string]$WordToComplete) + '*'
    return @($options) | Where-Object { $_ -like $pattern } | Select-Object -Unique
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

function Get-InstalledDependencies {
    param([string]$WorkingDir)
    $dependencies = @()
    $packageJsonPath = Join-Path $WorkingDir 'package.json'
    if (Test-Path $packageJsonPath) {
        try {
            $packageJson = Get-Content $packageJsonPath -Raw | ConvertFrom-Json
            foreach ($group in @('dependencies', 'devDependencies', 'optionalDependencies', 'peerDependencies')) {
                if ($packageJson.PSObject.Properties.Name -contains $group) {
                    $dependencies += @($packageJson.$group.PSObject.Properties | ForEach-Object { $_.Name })
                }
            }
        } catch { }
    }
    return @($dependencies | Select-Object -Unique)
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

        # Get the current command line. Use extent text so bare tokens like '--' are kept.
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
        # Escape user input so '[', '*', '?' etc. are matched literally by -like.
        $MatchPattern = [System.Management.Automation.WildcardPattern]::Escape([string]$WordToComplete) + '*'

        # True when the token under the cursor IS the subcommand name (e.g. `bun ch<Tab>`).
        # A trailing space makes the command line shorter than the cursor position, which
        # means we are already completing an argument of that subcommand (`bun check <Tab>`).
        $IsSubCommandToken = ($WordCount -eq 2 -and -not $IsOption -and $CommandLine.Length -ge $CursorPosition)

        if ($WordCount -eq 0) {
            # Nothing typed yet
            return
        }
        elseif ($WordCount -eq 1) {
            if (-not $IsOption) {
                if ($IsBrShortcut) {
                    # Just "br" - behave like "bun run": complete package.json scripts
                    $completions = Get-PackageScripts -WorkingDir $PWD.Path | Where-Object { $_ -like $MatchPattern }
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
                    $completions = Get-BunSubCommands | Where-Object { $_ -like $MatchPattern }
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
            $rawSubCommand = if ($IsBrShortcut) { 'run' } else { $Words[1] }
            $SubCommand = Resolve-BunSubCommand -Name $rawSubCommand
        }

        # Get working directory for script/dependency completion
        $cwd = $PWD.Path
        $cwdIndex = $Words.IndexOf('--cwd')
        if ($cwdIndex -ge 0 -and $cwdIndex + 1 -lt $Words.Count) {
            $cwd = $Words[$cwdIndex + 1]
        }

        __bun_debug "SubCommand: $SubCommand IsOption: $IsOption"

        # Handle based on subcommand
        $completions = @()
        $Tooltip = "Bun option"
        if ($script:BunCompletionData.OptionToolTips.ContainsKey($SubCommand)) {
            $Tooltip = $script:BunCompletionData.OptionToolTips[$SubCommand]
        }

        if ($IsSubCommandToken) {
            # Never re-suggest the subcommand that is already typed (e.g. `bun run`).
            $completions = @(Get-BunSubCommands | Where-Object {
                $_ -like $MatchPattern -and $_ -ne $WordToComplete
            })
            $Tooltip = "Bun subcommand"
        }
        else {
            switch ($SubCommand) {
                'run' {
                    if ($IsOption) {
                        $completions = Get-BunOptionsFor -Name 'run' -WordToComplete $WordToComplete
                    } else {
                        $completions = Get-PackageScripts -WorkingDir $cwd | Where-Object { $_ -like $MatchPattern }
                        $Tooltip = "package.json script"
                    }
                }
                'create' {
                    if ($IsOption) {
                        $completions = Get-BunOptionsFor -Name 'create' -WordToComplete $WordToComplete
                    } else {
                        $completions = $script:BunCompletionData.Templates | Where-Object { $_ -like $MatchPattern }
                        $Tooltip = "project template"
                    }
                }
                'pm' {
                    # Words: <bun|br> <pm> <nested command...>
                    $pmWords = @($Words | Select-Object -Skip 2)
                    $pmNested = $script:BunCompletionData.PmNested
                    $nestedKey = if ($pmWords.Count -ge 1 -and $pmNested.ContainsKey($pmWords[0])) { $pmWords[0] } else { $null }

                    if ($IsOption) {
                        $nestedFlags = if ($nestedKey) {
                            @($pmNested[$nestedKey] | Where-Object { $_.StartsWith('-') })
                        } else { @() }
                        if ($nestedFlags.Count -gt 0) {
                            $completions = @($nestedFlags) | Where-Object { $_ -like $MatchPattern }
                            $Tooltip = "bun pm $nestedKey option"
                        }
                        else {
                            $completions = Get-BunOptionsFor -Name 'pm' -WordToComplete $WordToComplete
                        }
                    }
                    elseif ($nestedKey) {
                        $completions = @($pmNested[$nestedKey]) | Where-Object { $_ -like $MatchPattern }
                        $Tooltip = "bun pm subcommand"
                    }
                    else {
                        $completions = $script:BunCompletionData.PmSubCommands | Where-Object { $_ -like $MatchPattern }
                        $Tooltip = "bun pm subcommand"
                    }
                }
                { $_ -in @('remove', 'update') } {
                    if ($IsOption) {
                        $completions = Get-BunOptionsFor -Name $SubCommand -WordToComplete $WordToComplete
                    } else {
                        $completions = Get-InstalledDependencies -WorkingDir $cwd | Where-Object { $_ -like $MatchPattern }
                        $Tooltip = "installed dependency"
                    }
                }
                default {
                    # Once a subcommand is typed, only its flags/arguments make sense here.
                    if ($IsOption) {
                        $completions = Get-BunOptionsFor -Name $SubCommand -WordToComplete $WordToComplete
                    }
                }
                }
        }

        __bun_debug "Completions count: $($completions.Count)"

        # Get the current mode (PSReadLine is not loaded in every host)
        $Mode = $null
        if (Get-Command Get-PSReadLineKeyHandler -ErrorAction SilentlyContinue) {
            try {
                $Mode = (Get-PSReadLineKeyHandler | Where-Object { $_.Key -eq "Tab" }).Function
            } catch { }
        }
        __bun_debug "Mode: $Mode"

        $Space = " "
        foreach ($comp in $completions) {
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

    # -Native is required for native executables such as bun.exe; it also works for the br function.
    Register-ArgumentCompleter -Native -CommandName 'bun', 'br' -ScriptBlock $completer

    Write-Host "Bun completions registered." -ForegroundColor Green
}

Register-BunCompletions
