<#
.SYNOPSIS
Exports the specified hashtable as a JSON file.

.PARAMETER LiteralPath
Specifies the destination path for the exported JSON file.

.PARAMETER Hashtable
Specifies the hashtable to export.

.PARAMETER Depth
Specifies the maximum depth of nested objects to include in the JSON representation.
#>
function Export-Json {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-Path -LiteralPath $_ -IsValid)) {
                    throw "The path '$($_)' is not valid."
                }
                if (-not ([System.IO.Path]::GetExtension($_) -in '.json', '.jsonc')) {
                    throw "The file '$($_)' must have a .json or .jsonc extension."
                }

                $true
            })]
        [string]$LiteralPath,
        [Parameter(Mandatory)]
        [hashtable]$Hashtable,
        [ValidateRange(1, 100)]
        [int]$Depth = 10
    )
    process {
        [string]$exportJsonFullName = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($LiteralPath)
        [string]$parentDirectoryFullName = [System.IO.Path]::GetDirectoryName($exportJsonFullName)

        if ($parentDirectoryFullName -eq '') {
            throw "Failed to resolve parent directory for '$($exportJsonFullName)'"
        }

        if (-not (Test-StrictPath -LiteralPath $parentDirectoryFullName -PathType 'Container')) {
            if ($PSCmdlet.ShouldProcess($parentDirectoryFullName, 'Create parent directory')) {
                # Set-Content throws exception if a parent directory does not exist.
                $null = New-Item -Path $parentDirectoryFullName -ItemType 'Directory' -Force
            }
        }
        if ($PSCmdlet.ShouldProcess($exportJsonFullName, 'Create JSON file (overwrite if it exists)')) {
            ConvertTo-Json -InputObject $Hashtable -Depth $Depth |
            Set-Content -LiteralPath $exportJsonFullName -Encoding 'utf8NoBOM'
        }
    }
}
