function Clear-GitUntrackedX {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Remove all untracked and ignored files and directories')) {
        # Removes all untracked files, including those in gitignore.
        &'git' 'clean' '-xdf'
    }
}

New-Alias -Name 'clx' -Value 'Clear-GitUntrackedX'
