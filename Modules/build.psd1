@{
    Path                       = './Source/MyDevTools.psd1'
    OutputDirectory            = '../MyDevTools'
    UnversionedOutputDirectory = $true
    Prefix                     = "Set-StrictMode -Version 3.0`n`$ErrorActionPreference = 'Stop'"
    Encoding                   = 'UTF8BOM'
    CopyDirectories            = @('Templates')
}
