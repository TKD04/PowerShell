function Clear-GitUntracked {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Remove untracked files and directories')) {
        &'git' 'clean' '-df'
    }
}

New-Alias -Name 'cl' -Value 'Clear-GitUntracked'
