<#
.SYNOPSIS
Converts image files in a specified directory into lossy WebP format using cwebp.

.PARAMETER LiteralPath
Specifies the path to the directory containing the target images.

.PARAMETER FileFilter
Specifies a file search pattern (e.g., "*.png", "*.jpg").

.PARAMETER Quality
Specifies the compression quality as an integer from 0 to 100.
Default is 75.

.PARAMETER Preset
Specifies a set of pre-defined parameters for various types of material.

.PARAMETER SleepOnCompletion
Specifies whether to put the computer to sleep after the image conversion is completed.

.NOTES
Prerequisite: The "cwebp" executable must be installed and available in the system's PATH.

.LINK
https://developers.google.com/speed/webp/docs/cwebp
#>
function ConvertTo-LossyWebP {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-StrictPath -LiteralPath $_)) {
                    throw "The path '$($_)' does not exist."
                }
                if (Test-StrictPath -LiteralPath $_ -PathType 'Leaf') {
                    throw "The path '$($_)' is not a directory."
                }

                $true
            })]
        [string]$LiteralPath,
        [Parameter(Mandatory)]
        [ValidatePattern('^(?=.*[\*\.])[^\\/:\<\>\|]+$')]
        [string]$FileFilter,
        [ValidateRange(0, 100)]
        [byte]$Quality = 75,
        [ValidateSet('default', 'photo', 'picture', 'drawing', 'icon', 'text')]
        [string]$Preset = 'default',
        [switch]$SleepOnCompletion
    )

    if (-not (Test-CommandExists -Command 'cwebp')) {
        throw 'The command "cwebp" does not exist.'
    }

    [string]$destDirectoryFullName = Convert-Path -LiteralPath $LiteralPath |
    Join-Path -ChildPath "webp_q$($Quality.ToString())"
    [string[]]$webpOptions = @(
        # Since -preset overwrites the other parameters' values (except the -q one),
        # this option should preferably appear first in the order of the arguments.
        '-preset', $Preset
        '-q', $Quality.ToString()
        '-m', '6'
        '-pass', '10'
        '-af'
        '-sharp_yuv'
        '-mt'
        '-progress'
    )

    if (Test-StrictPath -LiteralPath $destDirectoryFullName) {
        throw "The path '$($destDirectoryFullName)' is already in place."
    }

    Enable-SleepPrevention
    try {
        if ($PSCmdlet.ShouldProcess($destDirectoryFullName, 'Create destination directory')) {
            $null = New-Item -Path $destDirectoryFullName -ItemType 'Directory' -Force
        }
        Get-ChildItem -LiteralPath $LiteralPath -File -Filter $FileFilter |
        ForEach-Object {
            [string]$webpImageFullName = Join-Path -Path $destDirectoryFullName -ChildPath ($_.BaseName + '.webp')

            if ($PSCmdlet.ShouldProcess($webpImageFullName, 'Create converted WebP file')) {
                &'cwebp' $webpOptions '-o' $webpImageFullName '--' $_.FullName
            }
        }
    }
    finally {
        Disable-SleepPrevention
        if ($SleepOnCompletion) {
            Invoke-ComputerSleep
        }
    }
}
