function Remove-GitRepository {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath '.git' |
    Remove-DirectoryFast
}

Set-Alias -Name 'rmgh' -Value 'Remove-GitRepository'
