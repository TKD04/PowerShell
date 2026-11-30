function Clear-Directory {
    [OutputType([System.Void])]
    param ()

    Remove-DirectoryFast -LiteralPath $PWD.ProviderPath
}

Set-Alias -Name 'cldir' -Value 'Clear-Directory'

function Remove-GitRepository {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath '.git' |
    Remove-DirectoryFast
}

Set-Alias -Name 'rmgh' -Value 'Remove-GitRepository'

function Remove-NodeModule {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath 'node_modules' |
    Remove-DirectoryFast
}

New-Alias -Name 'rmnode' -Value 'Remove-NodeModule'
