function Update-GitRemote {
    &'git' 'pull' @args
}

New-Alias -Name 'pull' -Value 'Update-GitRemote'
