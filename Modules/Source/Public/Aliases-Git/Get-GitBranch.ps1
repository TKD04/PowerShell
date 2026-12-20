function Get-GitBranch {
    &'git' 'branch' @args
}

New-Alias -Name 'bra' -Value 'Get-GitBranch'
