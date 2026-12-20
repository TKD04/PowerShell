function Restore-Git {
    &'git' 'restore' @args
}

New-Alias -Name 'restore' -Value 'Restore-Git'
