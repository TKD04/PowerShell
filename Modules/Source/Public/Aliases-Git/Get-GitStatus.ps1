function Get-GitStatus {
    &'git' 'status' '-sb' @args
}

New-Alias -Name 'st' -Value 'Get-GitStatus'
