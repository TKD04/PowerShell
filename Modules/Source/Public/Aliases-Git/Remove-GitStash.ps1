function Remove-GitStash {
    &'git' 'stash' 'drop' @args
}

New-Alias -Name 'drop' -Value 'Remove-GitStash'
