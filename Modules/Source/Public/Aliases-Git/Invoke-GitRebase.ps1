function Invoke-GitRebase {
    &'git' 'rebase' @args
}

New-Alias -Name 'rebase' -Value 'Invoke-GitRebase'
