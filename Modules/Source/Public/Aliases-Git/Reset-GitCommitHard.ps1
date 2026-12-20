function Reset-GitCommitHard {
    &'git' 'reset' '--hard' @args
}

New-Alias -Name 'reh' -Value 'Reset-GitCommitHard'
