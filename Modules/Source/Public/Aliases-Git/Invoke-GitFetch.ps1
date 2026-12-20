function Invoke-GitFetch {
    &'git' 'fetch' @args
}

New-Alias -Name 'fetch' -Value 'Invoke-GitFetch'
