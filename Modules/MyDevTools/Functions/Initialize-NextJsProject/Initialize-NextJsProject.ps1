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
    [string]$pnpmLockYamlFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'pnpm-lock.yaml'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
    }
    if (-not (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container')) {
        throw 'Git repository must be initialized.'
    }
    if (-not (Test-StrictPath -LiteralPath $pnpmLockYamlFullName -PathType 'Leaf')) {
        throw "The path $($pnpmLockYamlFullName) does not exist."
    }
    if (-not (Test-GitClean)) {
        throw 'Git working tree or staging area must not contain any uncommitted changes.'
    }

    [string]$tsConfigJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'tsconfig.json'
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

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Initialize Next.js project')) {
        <# .gitignore #>
        # Replace the gitignore created by "create-next-app" with a custom gitignore
        # that combines rules for Windows, macOS, Linux, Node, and Next.js.
        [string]$gitIgnoreFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.gitignore'
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', 'OS_Node_Nextjs.gitignore' |
        Copy-Item -Destination $gitIgnoreFullName -Force

        <# pnpm-workspace.yaml #>
        # Add pnpm-workspace.yaml to allow required packages to run build scripts.
        [string]$pnpmWorkspaceYamlFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'pnpm-workspace.yaml'
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', 'pnpm-workspace.yaml' |
        Copy-Item -Destination $pnpmWorkspaceYamlFullName -Force

        <# globals.d.ts #>
        # Add globals.d.ts so layout.tsx can import "./global.css" without TypeScript errors.
        [string]$globalsDTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'globals.d.ts'
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', 'globals.d.ts' |
        Copy-Item -Destination $globalsDTsFullName -Force

        <# tsconfig.json #>
        $tsConfig['compilerOptions'] ??= @{}
        foreach ($key in $strictCompilerOptions.Keys) {
            $tsConfig['compilerOptions'][$key] = $strictCompilerOptions[$key]
        }
        Export-Json -LiteralPath $tsConfigJsonFullName -Hashtable $tsConfig -WhatIf $false

        Install-EsLint -Environment 'Next' -WhatIf $false
        Install-Oxfmt -UseTailwindCss -WhatIf $false
        Install-Vitest -WhatIf $false -WhatIf $false
        Initialize-VsCodeSetting -Environment 'Frontend' -WhatIf $false
        if ($DeployToGitHubPages) {
            [string]$workflowsDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.github' 'workflows'
            [string]$workflowYmlName = 'pnpm-nextjs.yml'
            [string]$workflowYmlFullName = Join-Path -Path $workflowsDirectoryFullName -ChildPath $workflowYmlName

            if (Test-Path -Path $workflowYmlFullName -PathType 'Leaf') {
                Write-Warning -Message 'The workflow file is already in place (skip).'
            }
            else {
                $null = New-Item -Path $workflowsDirectoryFullName -ItemType 'Directory' -Force
                Join-Path -Path $PSScriptRoot -ChildPath 'templates', $workflowYmlName |
                Copy-Item -Destination $workflowYmlFullName -Force
            }
            # Remove the preview script because GitHub Pages only serves static exports.
            Remove-NpmScript -ScriptName 'preview' -WhatIf $false
        }

        git add .
        git commit -m 'chore(scaffold): Next.js setup enhancements'

        Write-Host -Object '✅ Setup complete: Next.js project is now ready!' -ForegroundColor 'Green'
    }
}
