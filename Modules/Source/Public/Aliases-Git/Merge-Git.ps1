function Merge-Git {
    &'git' 'merge' @args
}

New-Alias -Name 'merge' -Value 'Merge-Git'
