<#
.SYNOPSIS
Puts the local computer into a sleep state.

.PARAMETER Minutes
Specifies the delay in minutes before putting the computer into a sleep state.

.NOTES
Prerequisite: Must be run on a Windows OS environment.
#>
function Invoke-ComputerSleep {
    [OutputType([System.Void])]
    param (
        [ValidateRange(0, 1440)]
        [int]$Minutes = 0
    )

    if (-not $IsWindows) {
        throw 'This function is supported only on Windows.'
    }

    [bool]$isSleepPreventionEnabled = $false

    try {
        if ($Minutes -gt 0) {
            Enable-SleepPrevention
            $isSleepPreventionEnabled = $true
            Start-Sleep -Seconds ($Minutes * 60)
            Disable-SleepPrevention
            $isSleepPreventionEnabled = $false
        }

        Add-Type -AssemblyName System.Windows.Forms
        [System.Windows.Forms.Application]::SetSuspendState([System.Windows.Forms.PowerState]::Suspend, $false, $false)
    }
    finally {
        if ($isSleepPreventionEnabled) {
            Disable-SleepPrevention
        }
    }
}
