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

# Resolved once. `br pa` must not pay for a switch or a fresh global-option array on every Tab.
$script:__bunGlobalOptions = @($script:BunCompletionData.GlobalLongOptions + $script:BunCompletionData.GlobalShortOptions)
$script:__bunOptionMap = @{
    'run'      = $script:BunCompletionData.RunOptions
    'test'     = $script:BunCompletionData.TestOptions
    'check'    = $script:BunCompletionData.CheckOptions
    'lint'     = $script:BunCompletionData.LintOptions
    'fmt'      = $script:BunCompletionData.FmtOptions
    'x'        = $script:BunCompletionData.XOptions
    'init'     = $script:BunCompletionData.InitOptions
    'create'   = $script:BunCompletionData.CreateOptions
    'install'  = $script:BunCompletionData.InstallOptions
    'add'      = $script:BunCompletionData.AddOptions
    'remove'   = $script:BunCompletionData.RemoveOptions
    'update'   = $script:BunCompletionData.UpdateOptions
    'audit'    = $script:BunCompletionData.AuditOptions
    'dedupe'   = $script:BunCompletionData.DedupeOptions
    'prune'    = $script:BunCompletionData.PruneOptions
    'outdated' = $script:BunCompletionData.OutdatedOptions
    'link'     = $script:BunCompletionData.InstallOptions
    'unlink'   = $script:BunCompletionData.InstallOptions
    'publish'  = $script:BunCompletionData.PublishOptions
    'patch'    = $script:BunCompletionData.PatchOptions
    'info'     = $script:BunCompletionData.InfoOptions
    'why'      = $script:BunCompletionData.WhyOptions
    'build'    = $script:BunCompletionData.BuildOptions
    'compile'  = $script:BunCompletionData.CompileOptions
    'pm'       = $script:__bunGlobalOptions
}
foreach ($__bunOptKey in @($script:__bunOptionMap.Keys)) {
    $__bunSeen = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    $__bunUnique = [System.Collections.Generic.List[string]]::new()
    foreach ($__bunOpt in $script:__bunOptionMap[$__bunOptKey]) {
        if ($__bunSeen.Add($__bunOpt)) { $__bunUnique.Add($__bunOpt) }
    }
    $script:__bunOptionMap[$__bunOptKey] = $__bunUnique.ToArray()
}
$script:__bunGlobalOptions = $script:__bunOptionMap['pm']
Remove-Variable __bunOptKey, __bunSeen, __bunUnique, __bunOpt -ErrorAction SilentlyContinue

$script:__bunPkgCache = @{}
$script:__bunUseJsonDocument = [bool]('System.Text.Json.JsonDocument' -as [type])
$script:__bunDepGroups = [string[]]@(
    'dependencies', 'devDependencies', 'optionalDependencies', 'peerDependencies'
)

$script:__bunCanReadKeyHandler = [bool](Get-Command Get-PSReadLineKeyHandler -ErrorAction SilentlyContinue)
$script:__bunEscapeRegex = [regex]::new(
    '\s|#|@|\$|;|,|''|\{|\}|\(|\)|"|`|\||<|>|&',
    [System.Text.RegularExpressions.RegexOptions]::Compiled
)
$script:__bunSpecialChars = [char[]]@(
    ' ', "`t", "`n", "`r", '#', '@', '$', ';', ',', "'", '{', '}', '(', ')', '"', '`', '|', '<', '>', '&'
)

function __bun_debug {
    if ($env:BUN_COMP_DEBUG) {
        [System.IO.File]::AppendAllText("$env:TMP\bun_comp_debug.log", "$args`r`n")
    }
}

function __bun_escapeCompletion {
    param([string]$Value)
    if ([string]::IsNullOrEmpty($Value) -or $Value.IndexOfAny($script:__bunSpecialChars) -lt 0) {
        return $Value
    }
    # '`$&' is a literal backtick plus the matched character, same as the -replace form.
    return $script:__bunEscapeRegex.Replace($Value, '`$&')
}

function __bun_collect {
    param($Items, [string]$Prefix, [string]$Except)
    $list = [System.Collections.Generic.List[string]]::new()
    if ($Items) {
        $checkPrefix = -not [string]::IsNullOrEmpty($Prefix)
        $checkExcept = -not [string]::IsNullOrEmpty($Except)
        foreach ($item in $Items) {
            if ($checkExcept -and $item -eq $Except) { continue }
            if ($checkPrefix -and -not $item.StartsWith($Prefix, [StringComparison]::OrdinalIgnoreCase)) { continue }
            $list.Add($item)
        }
    }
    Write-Output -NoEnumerate $list
}

function __bun_emitResults {
    param($Items, [string]$Tooltip, [bool]$ForceSpace)
    if ($null -eq $Items -or $Items.Count -eq 0) { return }

    $suffix = ''
    if ($ForceSpace) {
        $suffix = ' '
    }
    elseif ($script:__bunCanReadKeyHandler) {
        try {
            $mode = @(Get-PSReadLineKeyHandler -Chord 'Tab' -ErrorAction Stop)[0].Function
            if ($mode -eq 'Complete' -or $mode -eq 'MenuComplete') { $suffix = ' ' }
        }
        catch { }
    }

    foreach ($comp in $Items) {
        $insert = __bun_escapeCompletion $comp
        if ($suffix) { $insert += $suffix }
        [System.Management.Automation.CompletionResult]::new(
            $insert,
            $comp,
            'ParameterValue',
            $Tooltip
        )
    }
}

function Resolve-BunSubCommand {
    param([string]$Name)
    $aliases = $script:BunCompletionData.Aliases
    if ($aliases.ContainsKey($Name)) { return $aliases[$Name] }
    return $Name
}

function Get-BunOptionsFor {
    param([string]$Name, [string]$WordToComplete = '')

    $name = Resolve-BunSubCommand -Name $Name
    $options = $script:__bunOptionMap[$name]
    if ($null -eq $options) { $options = $script:__bunGlobalOptions }
    __bun_collect -Items $options -Prefix $WordToComplete
}

function __bun_parsePackageFile {
    param([string]$Path)
    $scripts = [System.Collections.Generic.List[string]]::new()
    $deps = [System.Collections.Generic.List[string]]::new()
    $seen = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    $text = [System.IO.File]::ReadAllText($Path)

    $depsByGroup = @{}
    if ($script:__bunUseJsonDocument) {
        $doc = $null
        try {
            $doc = [System.Text.Json.JsonDocument]::Parse($text)
            foreach ($prop in $doc.RootElement.EnumerateObject()) {
                if ($prop.Value.ValueKind -ne [System.Text.Json.JsonValueKind]::Object) { continue }
                if ($prop.Name -eq 'scripts') {
                    foreach ($scriptProp in $prop.Value.EnumerateObject()) {
                        $scripts.Add($scriptProp.Name)
                    }
                }
                elseif ($script:__bunDepGroups -contains $prop.Name) {
                    $names = [System.Collections.Generic.List[string]]::new()
                    foreach ($depProp in $prop.Value.EnumerateObject()) { $names.Add($depProp.Name) }
                    $depsByGroup[$prop.Name] = $names
                }
            }
        }
        finally {
            if ($null -ne $doc) { $doc.Dispose() }
        }
    }
    else {
        $packageJson = ConvertFrom-Json -InputObject $text
        $propNames = $packageJson.PSObject.Properties.Name
        if ($propNames -contains 'scripts' -and $packageJson.scripts) {
            foreach ($scriptProp in $packageJson.scripts.PSObject.Properties) {
                $scripts.Add($scriptProp.Name)
            }
        }
        foreach ($group in $script:__bunDepGroups) {
            if ($propNames -contains $group -and $packageJson.$group) {
                $names = [System.Collections.Generic.List[string]]::new()
                foreach ($depProp in $packageJson.$group.PSObject.Properties) { $names.Add($depProp.Name) }
                $depsByGroup[$group] = $names
            }
        }
    }

    foreach ($group in $script:__bunDepGroups) {
        $names = $depsByGroup[$group]
        if (-not $names) { continue }
        foreach ($name in $names) {
            if ($seen.Add($name)) { $deps.Add($name) }
        }
    }

    return @{
        Scripts      = $scripts.ToArray()
        Dependencies = $deps.ToArray()
    }
}

function Get-BunPackageInfo {
    param([string]$WorkingDir)
    if ([string]::IsNullOrWhiteSpace($WorkingDir)) { return $null }

    $packageJsonPath = Join-Path $WorkingDir 'package.json'
    $item = Get-Item -LiteralPath $packageJsonPath -ErrorAction SilentlyContinue
    if (-not $item) { return $null }

    $fullName = $item.FullName
    $stamp = $item.LastWriteTimeUtc.Ticks
    $cached = $script:__bunPkgCache[$fullName]
    if ($null -ne $cached -and $cached.Stamp -eq $stamp) {
        return $cached.Info
    }

    $info = $null
    try {
        $info = __bun_parsePackageFile -Path $fullName
    }
    catch {
        $info = $null
    }

    $script:__bunPkgCache[$fullName] = @{ Stamp = $stamp; Info = $info }
    return $info
}

function Get-PackageScripts {
    param([string]$WorkingDir)
    $info = Get-BunPackageInfo -WorkingDir $WorkingDir
    if ($null -eq $info) { return }
    $info.Scripts
}

function Get-InstalledDependencies {
    param([string]$WorkingDir)
    $info = Get-BunPackageInfo -WorkingDir $WorkingDir
    if ($null -eq $info) { return }
    $info.Dependencies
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

        # Tokens come from the AST so a double space or a cursor in the middle of a word
        # still lines up. Joining the words and comparing lengths treated `br pa` as a
        # bun subcommand (`patch`) whenever the cursor sat on that second token.
        $words = [System.Collections.Generic.List[string]]::new()
        $onToken = $false
        if ($CommandAst -and $CommandAst.CommandElements) {
            foreach ($element in $CommandAst.CommandElements) {
                $extent = $element.Extent
                $start = $extent.StartOffset
                if ($start -ge $CursorPosition) { break }

                $text = $extent.Text
                if ([string]::IsNullOrEmpty($text)) { continue }

                $end = $extent.EndOffset
                if ($end -ge $CursorPosition) {
                    $onToken = $true
                    if ($end -gt $CursorPosition) {
                        $len = $CursorPosition - $start
                        if ($len -le 0) { break }
                        if ($len -lt $text.Length) { $text = $text.Substring(0, $len) }
                    }
                    if ($text) { $words.Add($text) }
                    break
                }

                $words.Add($text)
            }
        }

        $word = [string]$WordToComplete
        __bun_debug "WordToComplete: $word Words: $($words -join ',') onToken: $onToken"

        if ($words.Count -eq 0) { return }

        $isBr = ($words[0] -eq 'br')
        $isOption = $word.StartsWith('-')

        if ($words.Count -eq 1) {
            if (-not $isOption) {
                if ($isBr) {
                    $info = Get-BunPackageInfo -WorkingDir ([string]$PWD.Path)
                    $scripts = if ($info) { $info.Scripts } else { $null }
                    __bun_emitResults -Items (__bun_collect -Items $scripts -Prefix $word) -Tooltip 'package.json script' -ForceSpace $true
                }
                else {
                    __bun_emitResults -Items (__bun_collect -Items $script:BunCompletionData.SubCommands -Prefix $word) -Tooltip 'Bun subcommand' -ForceSpace $true
                }
            }
            return
        }

        # `br` is `bun run`. The token after it is a script name (`br pa` -> `pack`),
        # never a builtin such as `patch`.
        $rawSubCommand = if ($isBr) { 'run' } else { $words[1] }
        $subCommand = Resolve-BunSubCommand -Name $rawSubCommand
        $isSubCommandToken = -not $isBr -and $words.Count -eq 2 -and $onToken -and -not $isOption

        $cwd = [string]$PWD.Path
        for ($i = 0; $i -lt $words.Count - 1; $i++) {
            if ($words[$i] -eq '--cwd') {
                $cwd = $words[$i + 1]
                break
            }
        }

        __bun_debug "SubCommand: $subCommand IsOption: $isOption br: $isBr subToken: $isSubCommandToken"

        $tooltip = 'Bun option'
        if ($script:BunCompletionData.OptionToolTips.ContainsKey($subCommand)) {
            $tooltip = $script:BunCompletionData.OptionToolTips[$subCommand]
        }

        $items = $null
        if ($isSubCommandToken) {
            $items = __bun_collect -Items $script:BunCompletionData.SubCommands -Prefix $word -Except $word
            $tooltip = 'Bun subcommand'
        }
        else {
            switch ($subCommand) {
                'run' {
                    if ($isOption) {
                        $items = Get-BunOptionsFor -Name 'run' -WordToComplete $word
                    }
                    else {
                        $info = Get-BunPackageInfo -WorkingDir $cwd
                        $scripts = if ($info) { $info.Scripts } else { $null }
                        $items = __bun_collect -Items $scripts -Prefix $word
                        $tooltip = 'package.json script'
                    }
                }
                'create' {
                    if ($isOption) {
                        $items = Get-BunOptionsFor -Name 'create' -WordToComplete $word
                    }
                    else {
                        $items = __bun_collect -Items $script:BunCompletionData.Templates -Prefix $word
                        $tooltip = 'project template'
                    }
                }
                'pm' {
                    $pmNested = $script:BunCompletionData.PmNested
                    $nestedKey = $null
                    if ($words.Count -ge 3 -and $pmNested.ContainsKey($words[2])) {
                        $nestedKey = $words[2]
                    }

                    if ($isOption) {
                        $flagList = $null
                        if ($nestedKey) {
                            $flagList = [System.Collections.Generic.List[string]]::new()
                            foreach ($entry in $pmNested[$nestedKey]) {
                                if ($entry.StartsWith('-', [StringComparison]::Ordinal)) { $flagList.Add($entry) }
                            }
                        }
                        if ($null -ne $flagList -and $flagList.Count -gt 0) {
                            $items = __bun_collect -Items $flagList -Prefix $word
                            $tooltip = "bun pm $nestedKey option"
                        }
                        else {
                            $items = Get-BunOptionsFor -Name 'pm' -WordToComplete $word
                        }
                    }
                    elseif ($nestedKey) {
                        $items = __bun_collect -Items $pmNested[$nestedKey] -Prefix $word
                        $tooltip = 'bun pm subcommand'
                    }
                    else {
                        $items = __bun_collect -Items $script:BunCompletionData.PmSubCommands -Prefix $word
                        $tooltip = 'bun pm subcommand'
                    }
                }
                { $_ -in @('remove', 'update') } {
                    if ($isOption) {
                        $items = Get-BunOptionsFor -Name $subCommand -WordToComplete $word
                    }
                    else {
                        $info = Get-BunPackageInfo -WorkingDir $cwd
                        $deps = if ($info) { $info.Dependencies } else { $null }
                        $items = __bun_collect -Items $deps -Prefix $word
                        $tooltip = 'installed dependency'
                    }
                }
                default {
                    if ($isOption) {
                        $items = Get-BunOptionsFor -Name $subCommand -WordToComplete $word
                    }
                }
            }
        }

        __bun_emitResults -Items $items -Tooltip $tooltip -ForceSpace $false
    }

    # -Native is required for native executables such as bun.exe; it also works for the br function.
    Register-ArgumentCompleter -Native -CommandName 'bun', 'br' -ScriptBlock $completer

    Write-Host "Bun completions registered." -ForegroundColor Green
}

Register-BunCompletions
