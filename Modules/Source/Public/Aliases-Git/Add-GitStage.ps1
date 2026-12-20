function Add-GitStage {
    &'git' 'add' @args
}

New-Alias -Name 'a' -Value 'Add-GitStage'
