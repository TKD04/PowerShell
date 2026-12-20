function Get-GitStash {
    &'git' 'stash' 'list' @args
}

New-Alias -Name 'stal' -Value 'Get-GitStash'
