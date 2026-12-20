function Submit-GitCommitAmend {
    &'git' 'commit' '--amend' @args
}

New-Alias -Name 'cam' -Value 'Submit-GitCommitAmend'
