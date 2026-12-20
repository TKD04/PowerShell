function Reset-GitStage {
    &'git' 'reset' 'HEAD' @args
}

New-Alias -Name 'unst' -Value 'Reset-GitStage'
