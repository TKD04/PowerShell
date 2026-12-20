function Clear-Directory {
    [OutputType([System.Void])]
    param ()

    Remove-DirectoryFast -LiteralPath $PWD.ProviderPath
}

Set-Alias -Name 'cldir' -Value 'Clear-Directory'
