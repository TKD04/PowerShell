function New-GitBranch {
    &'git' 'switch' '-c' @args
}

New-Alias -Name 'swc' -Value 'New-GitBranch'
