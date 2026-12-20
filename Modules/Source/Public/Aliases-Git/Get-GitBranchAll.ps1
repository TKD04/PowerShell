function Get-GitBranchAll {
    &'git' 'branch' '-a' @args
}

New-Alias -Name 'braa' -Value 'Get-GitBranchAll'
