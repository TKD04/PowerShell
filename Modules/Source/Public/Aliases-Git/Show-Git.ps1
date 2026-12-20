function Show-Git {
    &'git' 'show' @args
}

New-Alias -Name 'show' -Value 'Show-Git'
