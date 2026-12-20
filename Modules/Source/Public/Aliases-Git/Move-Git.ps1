function Move-Git {
    &'git' 'mv' @args
}

New-Alias -Name 'gmv' -Value 'Move-Git'
