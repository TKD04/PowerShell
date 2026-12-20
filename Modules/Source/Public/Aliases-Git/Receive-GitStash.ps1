function Receive-GitStash {
    &'git' 'stash' 'pop' @args
}

New-Alias -Name 'pop' -Value 'Receive-GitStash'
