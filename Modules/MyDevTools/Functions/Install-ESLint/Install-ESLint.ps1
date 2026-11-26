<#
.SYNOPSIS
Adds ESLint and its configuration to the current directory.

.PARAMETER Environment
Specifies the target environment:
- Node
- Vite (uses the browser configuration)
- ViteReact
- Next
#>
function Install-EsLint {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('Node', 'Vite', 'ViteReact', 'Next')]
        [string]$Environment
    )

    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
    }

    [string]$eslintConfigMjsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'eslint.config.mjs'
    [hashtable]$eslintConfigTemplates = @{
        'Node'      = 'eslint-node.config.mjs'
        'Vite'      = 'eslint-browser-vite.config.mjs'
        'ViteReact' = 'eslint-browser-vite-react.config.mjs'
        'Next'      = 'eslint-browser-next.config.mjs'
    }
    [string[]]$devDependencies = @(
        '@e18e/eslint-plugin'
        '@eslint/json'
        '@vitest/eslint-plugin'
        'eslint-config-prettier'
        'eslint-plugin-jsdoc'
        'eslint-plugin-perfectionist'
        'eslint-plugin-regexp'
        'eslint-plugin-security'
        'eslint-plugin-tsdoc'
        # eslint-plugin-unicorn@>=66.0.0 requires eslint@>=10.4.0.
        # Since eslint-config-airbnb-extended@^3 depends on eslint@^9,
        # we stick to eslint-plugin-unicorn@^65 for compatibility.
        'eslint-plugin-unicorn@^65'
        'globals'

        # Peer dependencies managed by eslint-config-airbnb-extended
        # (Review and update these locks when bumping major versions)
        '@eslint/js@^9'
        'eslint@^9'
        'eslint-config-airbnb-extended@^3'
    )

    if ($Environment -cmatch 'React$|^Next$') {
        $devDependencies += @(
            'eslint-plugin-react-hooks'
            'eslint-plugin-react-refresh'
            'eslint-plugin-tailwindcss'
            'eslint-plugin-testing-library'
        )
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install ESLint')) {
        switch ($Environment) {
            'ViteReact' {
                [string]$eslintConfigJsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'eslint.config.js'

                if (Test-StrictPath -LiteralPath $eslintConfigJsFullName -PathType 'Leaf') {
                    Remove-Item -LiteralPath $eslintConfigJsFullName
                }
            }
            'Next' {
                [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'
                [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
                [bool]$shouldRemoveNextJsLintConfig = $package.ContainsKey('scripts') -and
                $package['scripts'].ContainsKey('lint')

                if ($shouldRemoveNextJsLintConfig) {
                    pnpm rm 'eslint-config-next'
                }
            }
        }
        <# pnpm-workspace.yaml #>
        # Skip for Next.js because Initialize-NextJsProject provides
        # its own pnpm-workspace.yaml with allowBuilds entries
        # for esbuild, sharp, and unrs-resolver.
        if ($Environment -ne 'Next') {
            [string]$pnpmWorkspaceYmlName = 'pnpm-workspace.yaml'
            [string]$pnpmWorkspaceYmlFullName = Join-Path -Path $PWD.ProviderPath -ChildPath $pnpmWorkspaceYmlName

            Join-Path -Path $PSScriptRoot -ChildPath 'templates', $pnpmWorkspaceYmlName |
            Copy-Item -Destination $pnpmWorkspaceYmlFullName -Force
        }

        pnpm add -D @devDependencies
        Add-NpmScript -NameToScript @{
            'lint' = 'eslint . --cache'
        } -WhatIf $false
        Join-Path -Path $PSScriptRoot -ChildPath $eslintConfigTemplates[$Environment] |
        Copy-Item -Destination $eslintConfigMjsFullName -Force
    }
}
