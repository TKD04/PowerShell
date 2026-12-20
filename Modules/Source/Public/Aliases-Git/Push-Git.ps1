function Push-Git {
    &'git' 'push' @args
}

New-Alias -Name 'psh' -Value 'Push-Git'
