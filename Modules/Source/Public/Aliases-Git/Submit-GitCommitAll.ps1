function Submit-GitCommitAll {
    &'git' 'add' '.'
    &'git' 'commit' '-m' @args
}

New-Alias -Name 'ca' -Value 'Submit-GitCommitAll'
