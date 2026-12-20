function Add-GitStagePatch {
    &'git' 'add' '-p' @args
}

New-Alias -Name 'ap' -Value 'Add-GitStagePatch'
