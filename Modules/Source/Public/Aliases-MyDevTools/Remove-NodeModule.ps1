function Remove-NodeModule {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath 'node_modules' |
    Remove-DirectoryFast
}

New-Alias -Name 'rmnode' -Value 'Remove-NodeModule'
