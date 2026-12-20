function Remove-GitBranch {
    &'git' 'branch' '-d' @args
}

New-Alias -Name 'brad' -Value 'Remove-GitBranch'
