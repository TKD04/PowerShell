<#
.SYNOPSIS
Adds required packages to a Vite project.
Ensures that "bun" is installed on your system beforehand.
Otherwise, this function will throw an error.

.PARAMETER UseReact
Specifies whether to set up React support.

.PARAMETER DeployToGitHubPages
Specifies whether to deploy the site using GitHub Page.

.NOTES
Prerequisite:
  - Bun
#>
function Initialize-ViteProject {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$UseReact,
        [switch]$DeployToGitHubPages
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'
    [string]$bunLockFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'bun.lock'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }
    if (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container') {
        throw 'Git repository is already in place.'
    }
    # Ensure "TypeScript + React Compiler (Rolldown)" is selected for React projects.
    if ($UseReact) {
        [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
        [bool]$hasBabelPluginReactCompiler = $package.ContainsKey('devDependencies') -and $package['devDependencies'].ContainsKey('babel-plugin-react-compiler')

        if (-not $hasBabelPluginReactCompiler) {
            throw 'The package "babel-plugin-react-compiler" was not found. Select "TypeScript + React Compiler (Rolldown)" in "Select a variant" when initializing Vite.'
        }
    }

    Initialize-GitRepository -UseNode
    if (-not (Test-StrictPath -LiteralPath $bunLockFullName -PathType 'Leaf')) {
        if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install npm packages')) {
            &'bun' 'install'
        }
    }
    # Add the "@/ -> ./src" alias and Tailwind @import to the Vite config and CSS.
    if ($UseReact) {
        [string]$viteConfigTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'vite.config.ts'
        [string]$indexCssFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'src' 'index.css'

        if ($PSCmdlet.ShouldProcess($viteConfigTsFullName, 'Overwrite vite.config.ts configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-react.config.ts' |
            Copy-Item -Destination $viteConfigTsFullName -Force
        }
        if ($PSCmdlet.ShouldProcess($indexCssFullName, 'Overwrite index.css configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-react-index.css' |
            Copy-Item -Destination $indexCssFullName -Force
        }
    }
    else {
        [string]$viteConfigTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'vite.config.ts'
        [string]$styleCssFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'src' 'style.css'

        if ($PSCmdlet.ShouldProcess($viteConfigTsFullName, 'Overwrite vite.config.ts configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite.config.ts' |
            Copy-Item -Destination $viteConfigTsFullName -Force
        }
        if ($PSCmdlet.ShouldProcess($styleCssFullName, 'Overwrite style.css configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-style.css' |
            Copy-Item -Destination $styleCssFullName -Force
        }
    }
    Install-TypeScript -Environment ($UseReact ? 'ViteReact' : 'Vite')
    Install-EsLint -Environment ($UseReact ? 'ViteReact' : 'Vite')
    Install-Vitest
    Install-TailwindCss -IsVite
    Initialize-VsCodeSetting -Environment 'Frontend'
    Add-NpmScript -NameToScript @{
        'dev'     = 'vite --open'
        'preview' = 'vite preview --open'
    }
    if ($DeployToGitHubPages) {
        [string]$workflowsDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.github' 'workflows'
        [string]$workflowYmlName = 'deploy-github-pages.yml'
        [string]$workflowYmlFullName = Join-Path -Path $workflowsDirectoryFullName -ChildPath $workflowYmlName

        if ($PSCmdlet.ShouldProcess($workflowsDirectoryFullName, 'Create GitHub Actions workflows directory')) {
            $null = New-Item -Path $workflowsDirectoryFullName -ItemType 'Directory' -Force
        }
        if ($PSCmdlet.ShouldProcess($workflowYmlFullName, "Create '$($workflowYmlName)' file (overwrite if it exists)")) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $workflowYmlName |
            Copy-Item -Destination $workflowYmlFullName -Force
        }
    }

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create setup commit')) {
        &'git' 'add' '--' '.'
        &'git' 'commit' '-m' 'chore(scaffold): Vite project setup'
    }

    Write-Host -Object '✅ Setup complete: Vite project is now ready!' -ForegroundColor 'Green'
}
