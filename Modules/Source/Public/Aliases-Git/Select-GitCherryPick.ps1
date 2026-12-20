function Select-GitCherryPick {
    &'git' 'cherry-pick' @args
}

New-Alias -Name 'cherry' -Value 'Select-GitCherryPick'
