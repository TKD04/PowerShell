function Reset-GitCommitMixed {
    &'git' 'reset' @args
}

New-Alias -Name 'rem' -Value 'Reset-GitCommitMixed'
