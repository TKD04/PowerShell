<#
.SYNOPSIS
Initializes a git repository in the current directory.

.PARAMETER UseNode
Specifies whether to add a gitignore file for Node.js projects.
#>
function Initialize-GitRepository {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param(
        [switch]$UseNode
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$gitignoreFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.gitignore'
    [string]$templateGitignoreName = $UseNode ? 'OS_Node.gitignore' : 'OS.gitignore'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container') {
        throw 'Git repository is already in place.'
    }

    if ($PSCmdlet.ShouldProcess($gitignoreFullName, "Create .gitignore from '$($templateGitignoreName)' (overwrite if it exists)")) {
        Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $templateGitignoreName |
        Copy-Item -Destination $gitignoreFullName -Force
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Initialize Git repository')) {
        &'git' 'init'
        &'git' 'add' '--' $gitignoreFullName
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create initial commit')) {
        &'git' 'commit' '-m' 'chore: initial commit'

    }
}

Set-Alias -Name 'ginit' -Value 'Initialize-GitRepository'
