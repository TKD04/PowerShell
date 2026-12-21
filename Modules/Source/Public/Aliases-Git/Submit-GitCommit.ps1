function Submit-GitCommit {
    &'git' 'commit' '-m' @args
}

New-Alias -Name 'c' -Value 'Submit-GitCommit'
