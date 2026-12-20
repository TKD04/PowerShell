function Remove-Git {
    &'git' 'rm' @args
}

New-Alias -Name 'grm' -Value 'Remove-Git'
