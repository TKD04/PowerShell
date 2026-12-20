function Submit-GitCommitAmendNoEdit {
    &'git' 'commit' '--amend' '--no-edit' @args
}

New-Alias -Name 'camn' -Value 'Submit-GitCommitAmendNoEdit'
