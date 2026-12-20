function Save-GitStashUntracked {
    &'git' 'stash' '-u' @args
}

New-Alias -Name 'sta' -Value 'Save-GitStashUntracked'
