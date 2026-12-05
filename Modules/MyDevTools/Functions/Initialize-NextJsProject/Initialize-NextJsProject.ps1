<#
.SYNOPSIS
Adds required packages to a Next.js project.
Uses the command "pnpm dlx create-next-app@latest --use-pnpm" to create the project first.
Otherwise, this function will throw an error.

.PARAMETER DeployToGitHubPages
Specifies whether to deploy the site using GitHub Pages.
#>
function Initialize-NextJsProject {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$DeployToGitHubPages
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'
    [string]$pnpmLockYamlFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'pnpm-lock.yaml'
    [string]$tsConfigJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'tsconfig.json'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
    }
    if (-not (Test-GitClean)) {
        throw 'Git working tree or staging area must not contain any uncommitted changes.'
    }
    if (-not (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container')) {
        throw 'Git repository must be initialized.'
    }
    if (-not(Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf')) {
        throw "The path '$($packageJsonFullName)' does not exist."
    }
    if (-not (Test-StrictPath -LiteralPath $pnpmLockYamlFullName -PathType 'Leaf')) {
        throw "The path '$($pnpmLockYamlFullName)' does not exist."
    }
    if (-not (Test-StrictPath -LiteralPath $tsConfigJsonFullName -PathType 'Leaf')) {
        throw "The path '$($tsConfigJsonFullName)' does not exist."
    }

    [hashtable]$tsConfig = Import-Json -LiteralPath $tsConfigJsonFullName
    [hashtable]$strictCompilerOptions = @{
        <# Type Checking #>
        'allowUnreachableCode'               = $false
        'allowUnusedLabels'                  = $false
        'exactOptionalPropertyTypes'         = $true
        'noFallthroughCasesInSwitch'         = $true
        'noImplicitOverride'                 = $true
        'noImplicitReturns'                  = $true
        'noPropertyAccessFromIndexSignature' = $true
        'noUncheckedIndexedAccess'           = $true
        'noUnusedLocals'                     = $true
        'noUnusedParameters'                 = $true
        <# Modules #>
        'noUncheckedSideEffectImports'       = $true
        <# Interop Constraints #>
        'erasableSyntaxOnly'                 = $true
        'forceConsistentCasingInFileNames'   = $true
        'verbatimModuleSyntax'               = $true
        <# Language and Environment #>
        'useDefineForClassFields'            = $true
        <# Projects #>
        'tsBuildInfoFile'                    = './node_modules/.tmp/tsconfig.tsbuildinfo'
    }

    <# .gitignore #>
    # Replace the gitignore created by "create-next-app" with a custom gitignore
    # that combines rules for Windows, macOS, Linux, Node, and Next.js.
    [string]$gitIgnoreFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.gitignore'
    [string]$gitIgnoreTemplateName = 'OS_Node_Nextjs.gitignore'
    if ($PSCmdlet.ShouldProcess($gitIgnoreFullName, "Overwrite Next.js .gitignore from '$($gitIgnoreTemplateName)' (broader rules)")) {
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', $gitIgnoreTemplateName |
        Copy-Item -Destination $gitIgnoreFullName -Force
    }

    <# pnpm-workspace.yaml #>
    # Add pnpm-workspace.yaml to allow required packages to run build scripts.
    [string]$pnpmWorkspaceYamlFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'pnpm-workspace.yaml'
    if ($PSCmdlet.ShouldProcess($pnpmWorkspaceYamlFullName, 'Create pnpm-workspace.yaml')) {
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', 'pnpm-workspace.yaml' |
        Copy-Item -Destination $pnpmWorkspaceYamlFullName -Force
    }

    <# globals.d.ts #>
    # Add globals.d.ts so layout.tsx can import "./global.css" without TypeScript errors.
    [string]$globalsDTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'globals.d.ts'
    if ($PSCmdlet.ShouldProcess($globalsDTsFullName, 'Create globals.d.ts')) {
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', 'globals.d.ts' |
        Copy-Item -Destination $globalsDTsFullName -Force
    }

    <# tsconfig.json #>
    $tsConfig['compilerOptions'] ??= @{}
    foreach ($key in $strictCompilerOptions.Keys) {
        $tsConfig['compilerOptions'][$key] = $strictCompilerOptions[$key]
    }
    if ($PSCmdlet.ShouldProcess($tsConfigJsonFullName, 'Add stricter compiler options to tsconfig.json')) {
        Export-Json -LiteralPath $tsConfigJsonFullName -Hashtable $tsConfig
    }

    Install-EsLint -Environment 'Next'
    Install-Oxfmt -UseTailwindCss
    Install-Vitest
    Initialize-VsCodeSetting -Environment 'Frontend'
    if ($DeployToGitHubPages) {
        [string]$workflowsDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.github' 'workflows'
        [string]$workflowYmlName = 'pnpm-nextjs.yml'
        [string]$workflowYmlFullName = Join-Path -Path $workflowsDirectoryFullName -ChildPath $workflowYmlName

        if ($PSCmdlet.ShouldProcess($workflowsDirectoryFullName, 'Create GitHub Actions workflows directory')) {
            $null = New-Item -Path $workflowsDirectoryFullName -ItemType 'Directory' -Force
        }
        if ($PSCmdlet.ShouldProcess($workflowYmlFullName, "Create '$($workflowYmlName)' (overwrite if it exists)")) {
            Join-Path -Path $PSScriptRoot -ChildPath 'templates', $workflowYmlName |
            Copy-Item -Destination $workflowYmlFullName -Force
        }
        # Remove the preview script because GitHub Pages only serves static exports.
        if ($PSCmdlet.ShouldProcess($packageJsonFullName, "Remove 'preview' script from package.json")) {
            Remove-NpmScript -ScriptName 'preview'
        }
    }

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create setup commit')) {
        &'git' 'add' '.'
        &'git' 'commit' '-m' 'chore(scaffold): Next.js setup enhancements'
    }

    Write-Host -Object '✅ Setup complete: Next.js project is now ready!' -ForegroundColor 'Green'
}
