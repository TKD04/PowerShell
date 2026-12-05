<#
.SYNOPSIS
Initializes pnpm project in the current directory.
#>
function Initialize-PnpmProject {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param()

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'corepack')) {
        throw 'The command "corepack" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
    }
    if (-not (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container')) {
        throw 'Git repository must be initialized.'
    }
    if (Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf') {
        throw "The path '$($packageJsonFullName)' is already in place."
    }

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Initialize pnpm project')) {
        &'corepack' 'prepare' 'pnpm@latest' '--activate'
        &'pnpm' 'init'
    }
    if (-not (Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf')) {
        throw "The path '$($packageJsonFullName)' does not exist."
    }
    [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
    $package['private'] = $true
    if ($PSCmdlet.ShouldProcess($packageJsonFullName, 'Set "private": true in package.json')) {
        Export-Json -LiteralPath $packageJsonFullName -Hashtable $package
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create setup commit')) {
        &'git' 'add' '.'
        &'git' 'commit' '-m' 'chore: init pnpm project'
    }
}

Set-Alias -Name 'pinit' -Value 'Initialize-PnpmProject'
