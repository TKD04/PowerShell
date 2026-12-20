function Get-GitDiff {
    &'git' 'diff' @args
}

New-Alias -Name 'dif' -Value 'Get-GitDiff'
