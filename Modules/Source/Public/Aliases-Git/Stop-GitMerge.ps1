function Stop-GitMerge {
    &'git' 'merge' '--abort' @args
}

New-Alias -Name 'mergea' -Value 'Stop-GitMerge'
