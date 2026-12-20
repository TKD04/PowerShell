function Get-GitStageDiff {
    &'git' 'diff' '--staged' @args
}

New-Alias -Name 'difs' -Value 'Get-GitStageDiff'
