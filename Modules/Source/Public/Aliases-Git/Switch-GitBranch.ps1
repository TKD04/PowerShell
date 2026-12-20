function Switch-GitBranch {
    &'git' 'switch' @args
}
New-Alias -Name 'swb' -Value 'Switch-GitBranch'
