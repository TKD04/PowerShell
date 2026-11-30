function Clear-Directory {
    [OutputType([System.Void])]
    param ()

    Remove-DirectoryFast -Directory $PWD
}

Set-Alias -Name 'cldir' -Value 'Clear-Directory'

function Remove-GitRepository {
    [OutputType([System.Void])]
    param()

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'

    Remove-DirectoryFast -Directory $gitDirectoryFullName
}

Set-Alias -Name 'rmgh' -Value 'Remove-GitRepository'

function Remove-NodeModule {
    [OutputType([System.Void])]
    param()

    [string]$nodeModulesDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'node_modules'

    Remove-DirectoryFast -Directory $nodeModulesDirectoryFullName
}

New-Alias -Name 'rmnode' -Value 'Remove-NodeModule'
