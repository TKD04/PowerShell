# https://devblogs.microsoft.com/scripting/use-a-powershell-function-to-see-if-a-command-exists/
<#
.SYNOPSIS
Tests whether the specified command exists.

.PARAMETER Command
Specifies the name of the command to test.
#>
function Test-CommandExists {
    [OutputType([System.Boolean])]
    param (
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrWhiteSpace()]
        [string]$Command
    )
    process {
        [System.Management.Automation.ActionPreference]$oldErrorActionPreference = $ErrorActionPreference

        $ErrorActionPreference = 'Stop'
        try {
            if (Get-Command -Name $Command) {
                $true
            }
        }
        catch {
            $false
        }
        finally {
            $ErrorActionPreference = $oldErrorActionPreference
        }
    }
}
