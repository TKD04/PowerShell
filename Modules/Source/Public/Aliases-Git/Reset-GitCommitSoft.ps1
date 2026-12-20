function Reset-GitCommitSoft {
    &'git' 'reset' '--soft' @args
}

New-Alias -Name 'res' -Value 'Reset-GitCommitSoft'
