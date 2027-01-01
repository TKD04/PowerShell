#Region 'PREFIX' -1

Set-StrictMode -Version 3.0
$ErrorActionPreference = 'Stop'
#EndRegion 'PREFIX'
#Region '.\Public\Add-NpmScript.ps1' -1

<#
.SYNOPSIS
Adds one or more npm scripts to the "scripts" section of package.json.

.PARAMETER NameToScript
Specifies a hashtable containing pairs of script names and their corresponding commands.
#>
function Add-NpmScript {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [hashtable]$NameToScript
    )

    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'

    if (-not (Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf')) {
        throw "The path '$($packageJsonFullName)' does not exist."
    }

    [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
    [string]$scriptNames = $NameToScript.Keys -join ', '

    $package['scripts'] ??= @{}
    foreach ($key in $NameToScript.Keys) {
        $package['scripts'][$key] = $NameToScript[$key]
    }
    if ($PSCmdlet.ShouldProcess($packageJsonFullName, "Add npm script(s): [$($scriptNames)]")) {
        Export-Json -LiteralPath $packageJsonFullName -Hashtable $package
    }
}
#EndRegion '.\Public\Add-NpmScript.ps1' 33
#Region '.\Public\Aliases-Bun\New-BunNextJsProject.ps1' -1

function New-BunNextJsProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'next-app@latest'
}

New-Alias -Name 'bnnext' -Value 'New-BunNextJsProject'
#EndRegion '.\Public\Aliases-Bun\New-BunNextJsProject.ps1' 10
#Region '.\Public\Aliases-Bun\New-BunViteProject.ps1' -1

function New-BunViteProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'vite'
}

New-Alias -Name 'bnvite' -Value 'New-BunViteProject'
#EndRegion '.\Public\Aliases-Bun\New-BunViteProject.ps1' 10
#Region '.\Public\Aliases-Bun\Start-BunServe.ps1' -1

function Start-BunServe {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bunx' 'serve@latest' @args
}

New-Alias -Name 'bnserve' -Value 'Start-BunServe'
#EndRegion '.\Public\Aliases-Bun\Start-BunServe.ps1' 10
#Region '.\Public\Aliases-Git\Add-GitStage.ps1' -1

function Add-GitStage {
    &'git' 'add' @args
}

New-Alias -Name 'a' -Value 'Add-GitStage'
#EndRegion '.\Public\Aliases-Git\Add-GitStage.ps1' 6
#Region '.\Public\Aliases-Git\Add-GitStagePatch.ps1' -1

function Add-GitStagePatch {
    &'git' 'add' '-p' @args
}

New-Alias -Name 'ap' -Value 'Add-GitStagePatch'
#EndRegion '.\Public\Aliases-Git\Add-GitStagePatch.ps1' 6
#Region '.\Public\Aliases-Git\Clear-GitUntracked.ps1' -1

function Clear-GitUntracked {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Remove untracked files and directories')) {
        &'git' 'clean' '-df'
    }
}

New-Alias -Name 'cl' -Value 'Clear-GitUntracked'
#EndRegion '.\Public\Aliases-Git\Clear-GitUntracked.ps1' 11
#Region '.\Public\Aliases-Git\Clear-GitUntrackedX.ps1' -1

function Clear-GitUntrackedX {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Remove all untracked and ignored files and directories')) {
        # Removes all untracked files, including those in gitignore.
        &'git' 'clean' '-xdf'
    }
}

New-Alias -Name 'clx' -Value 'Clear-GitUntrackedX'
#EndRegion '.\Public\Aliases-Git\Clear-GitUntrackedX.ps1' 12
#Region '.\Public\Aliases-Git\Find-GitLog.ps1' -1

function Find-GitLog {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an%]Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' "--grep=$($args)"
}

New-Alias -Name 'lgrep' -Value 'Find-GitLog'
#EndRegion '.\Public\Aliases-Git\Find-GitLog.ps1' 8
#Region '.\Public\Aliases-Git\Get-GitBranch.ps1' -1

function Get-GitBranch {
    &'git' 'branch' @args
}

New-Alias -Name 'bra' -Value 'Get-GitBranch'
#EndRegion '.\Public\Aliases-Git\Get-GitBranch.ps1' 6
#Region '.\Public\Aliases-Git\Get-GitBranchAll.ps1' -1

function Get-GitBranchAll {
    &'git' 'branch' '-a' @args
}

New-Alias -Name 'braa' -Value 'Get-GitBranchAll'
#EndRegion '.\Public\Aliases-Git\Get-GitBranchAll.ps1' 6
#Region '.\Public\Aliases-Git\Get-GitDiff.ps1' -1

function Get-GitDiff {
    &'git' 'diff' @args
}

New-Alias -Name 'dif' -Value 'Get-GitDiff'
#EndRegion '.\Public\Aliases-Git\Get-GitDiff.ps1' 6
#Region '.\Public\Aliases-Git\Get-GitLog.ps1' -1

function Get-GitLog {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an]%Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' @args
}

New-Alias -Name 'l' -Value 'Get-GitLog'
#EndRegion '.\Public\Aliases-Git\Get-GitLog.ps1' 8
#Region '.\Public\Aliases-Git\Get-GitLog3.ps1' -1

function Get-GitLog3 {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an]%Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' '-3' @args
}

New-Alias -Name 'll' -Value 'Get-GitLog3'
#EndRegion '.\Public\Aliases-Git\Get-GitLog3.ps1' 8
#Region '.\Public\Aliases-Git\Get-GitStageDiff.ps1' -1

function Get-GitStageDiff {
    &'git' 'diff' '--staged' @args
}

New-Alias -Name 'difs' -Value 'Get-GitStageDiff'
#EndRegion '.\Public\Aliases-Git\Get-GitStageDiff.ps1' 6
#Region '.\Public\Aliases-Git\Get-GitStash.ps1' -1

function Get-GitStash {
    &'git' 'stash' 'list' @args
}

New-Alias -Name 'stal' -Value 'Get-GitStash'
#EndRegion '.\Public\Aliases-Git\Get-GitStash.ps1' 6
#Region '.\Public\Aliases-Git\Get-GitStatus.ps1' -1

function Get-GitStatus {
    &'git' 'status' '-sb' @args
}

New-Alias -Name 'st' -Value 'Get-GitStatus'
#EndRegion '.\Public\Aliases-Git\Get-GitStatus.ps1' 6
#Region '.\Public\Aliases-Git\Invoke-GitCheckout.ps1' -1

function Invoke-GitCheckout {
    &'git' 'checkout' @args
}
New-Alias -Name 'che' -Value 'Invoke-GitCheckout'
#EndRegion '.\Public\Aliases-Git\Invoke-GitCheckout.ps1' 5
#Region '.\Public\Aliases-Git\Invoke-GitFetch.ps1' -1

function Invoke-GitFetch {
    &'git' 'fetch' @args
}

New-Alias -Name 'fetch' -Value 'Invoke-GitFetch'
#EndRegion '.\Public\Aliases-Git\Invoke-GitFetch.ps1' 6
#Region '.\Public\Aliases-Git\Invoke-GitRebase.ps1' -1

function Invoke-GitRebase {
    &'git' 'rebase' @args
}

New-Alias -Name 'rebase' -Value 'Invoke-GitRebase'
#EndRegion '.\Public\Aliases-Git\Invoke-GitRebase.ps1' 6
#Region '.\Public\Aliases-Git\Merge-Git.ps1' -1

function Merge-Git {
    &'git' 'merge' @args
}

New-Alias -Name 'merge' -Value 'Merge-Git'
#EndRegion '.\Public\Aliases-Git\Merge-Git.ps1' 6
#Region '.\Public\Aliases-Git\Move-Git.ps1' -1

function Move-Git {
    &'git' 'mv' @args
}

New-Alias -Name 'gmv' -Value 'Move-Git'
#EndRegion '.\Public\Aliases-Git\Move-Git.ps1' 6
#Region '.\Public\Aliases-Git\New-GitBranch.ps1' -1

function New-GitBranch {
    &'git' 'switch' '-c' @args
}

New-Alias -Name 'swc' -Value 'New-GitBranch'
#EndRegion '.\Public\Aliases-Git\New-GitBranch.ps1' 6
#Region '.\Public\Aliases-Git\Push-Git.ps1' -1

function Push-Git {
    &'git' 'push' @args
}

New-Alias -Name 'psh' -Value 'Push-Git'
#EndRegion '.\Public\Aliases-Git\Push-Git.ps1' 6
#Region '.\Public\Aliases-Git\Receive-GitStash.ps1' -1

function Receive-GitStash {
    &'git' 'stash' 'pop' @args
}

New-Alias -Name 'pop' -Value 'Receive-GitStash'
#EndRegion '.\Public\Aliases-Git\Receive-GitStash.ps1' 6
#Region '.\Public\Aliases-Git\Remove-Git.ps1' -1

function Remove-Git {
    &'git' 'rm' @args
}

New-Alias -Name 'grm' -Value 'Remove-Git'
#EndRegion '.\Public\Aliases-Git\Remove-Git.ps1' 6
#Region '.\Public\Aliases-Git\Remove-GitBranch.ps1' -1

function Remove-GitBranch {
    &'git' 'branch' '-d' @args
}

New-Alias -Name 'brad' -Value 'Remove-GitBranch'
#EndRegion '.\Public\Aliases-Git\Remove-GitBranch.ps1' 6
#Region '.\Public\Aliases-Git\Remove-GitStash.ps1' -1

function Remove-GitStash {
    &'git' 'stash' 'drop' @args
}

New-Alias -Name 'drop' -Value 'Remove-GitStash'
#EndRegion '.\Public\Aliases-Git\Remove-GitStash.ps1' 6
#Region '.\Public\Aliases-Git\Reset-GitCommitHard.ps1' -1

function Reset-GitCommitHard {
    &'git' 'reset' '--hard' @args
}

New-Alias -Name 'reh' -Value 'Reset-GitCommitHard'
#EndRegion '.\Public\Aliases-Git\Reset-GitCommitHard.ps1' 6
#Region '.\Public\Aliases-Git\Reset-GitCommitMixed.ps1' -1

function Reset-GitCommitMixed {
    &'git' 'reset' @args
}

New-Alias -Name 'rem' -Value 'Reset-GitCommitMixed'
#EndRegion '.\Public\Aliases-Git\Reset-GitCommitMixed.ps1' 6
#Region '.\Public\Aliases-Git\Reset-GitCommitSoft.ps1' -1

function Reset-GitCommitSoft {
    &'git' 'reset' '--soft' @args
}

New-Alias -Name 'res' -Value 'Reset-GitCommitSoft'
#EndRegion '.\Public\Aliases-Git\Reset-GitCommitSoft.ps1' 6
#Region '.\Public\Aliases-Git\Reset-GitStage.ps1' -1

function Reset-GitStage {
    &'git' 'reset' 'HEAD' @args
}

New-Alias -Name 'unst' -Value 'Reset-GitStage'
#EndRegion '.\Public\Aliases-Git\Reset-GitStage.ps1' 6
#Region '.\Public\Aliases-Git\Restore-Git.ps1' -1

function Restore-Git {
    &'git' 'restore' @args
}

New-Alias -Name 'restore' -Value 'Restore-Git'
#EndRegion '.\Public\Aliases-Git\Restore-Git.ps1' 6
#Region '.\Public\Aliases-Git\Save-GitStashUntracked.ps1' -1

function Save-GitStashUntracked {
    &'git' 'stash' '-u' @args
}

New-Alias -Name 'sta' -Value 'Save-GitStashUntracked'
#EndRegion '.\Public\Aliases-Git\Save-GitStashUntracked.ps1' 6
#Region '.\Public\Aliases-Git\Select-GitCherryPick.ps1' -1

function Select-GitCherryPick {
    &'git' 'cherry-pick' @args
}

New-Alias -Name 'cherry' -Value 'Select-GitCherryPick'
#EndRegion '.\Public\Aliases-Git\Select-GitCherryPick.ps1' 6
#Region '.\Public\Aliases-Git\Show-Git.ps1' -1

function Show-Git {
    &'git' 'show' @args
}

New-Alias -Name 'show' -Value 'Show-Git'
#EndRegion '.\Public\Aliases-Git\Show-Git.ps1' 6
#Region '.\Public\Aliases-Git\Stop-GitMerge.ps1' -1

function Stop-GitMerge {
    &'git' 'merge' '--abort' @args
}

New-Alias -Name 'mergea' -Value 'Stop-GitMerge'
#EndRegion '.\Public\Aliases-Git\Stop-GitMerge.ps1' 6
#Region '.\Public\Aliases-Git\Submit-GitCommit.ps1' -1

function Submit-GitCommit {
    &'git' 'commit' '-m' @args
}

New-Alias -Name 'c' -Value 'Submit-GitCommit'
#EndRegion '.\Public\Aliases-Git\Submit-GitCommit.ps1' 6
#Region '.\Public\Aliases-Git\Submit-GitCommitAll.ps1' -1

function Submit-GitCommitAll {
    &'git' 'add' '.'
    &'git' 'commit' '-m' @args
}

New-Alias -Name 'ca' -Value 'Submit-GitCommitAll'
#EndRegion '.\Public\Aliases-Git\Submit-GitCommitAll.ps1' 7
#Region '.\Public\Aliases-Git\Submit-GitCommitAmend.ps1' -1

function Submit-GitCommitAmend {
    &'git' 'commit' '--amend' @args
}

New-Alias -Name 'cam' -Value 'Submit-GitCommitAmend'
#EndRegion '.\Public\Aliases-Git\Submit-GitCommitAmend.ps1' 6
#Region '.\Public\Aliases-Git\Submit-GitCommitAmendNoEdit.ps1' -1

function Submit-GitCommitAmendNoEdit {
    &'git' 'commit' '--amend' '--no-edit' @args
}

New-Alias -Name 'camn' -Value 'Submit-GitCommitAmendNoEdit'
#EndRegion '.\Public\Aliases-Git\Submit-GitCommitAmendNoEdit.ps1' 6
#Region '.\Public\Aliases-Git\Switch-GitBranch.ps1' -1

function Switch-GitBranch {
    &'git' 'switch' @args
}
New-Alias -Name 'swb' -Value 'Switch-GitBranch'
#EndRegion '.\Public\Aliases-Git\Switch-GitBranch.ps1' 5
#Region '.\Public\Aliases-Git\Update-GitRemote.ps1' -1

function Update-GitRemote {
    &'git' 'pull' @args
}

New-Alias -Name 'pull' -Value 'Update-GitRemote'
#EndRegion '.\Public\Aliases-Git\Update-GitRemote.ps1' 6
#Region '.\Public\Aliases-MyDevTools\Clear-Directory.ps1' -1

function Clear-Directory {
    [OutputType([System.Void])]
    param ()

    Remove-DirectoryFast -LiteralPath $PWD.ProviderPath
}

Set-Alias -Name 'cldir' -Value 'Clear-Directory'
#EndRegion '.\Public\Aliases-MyDevTools\Clear-Directory.ps1' 9
#Region '.\Public\Aliases-MyDevTools\Remove-GitRepository.ps1' -1

function Remove-GitRepository {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath '.git' |
    Remove-DirectoryFast
}

Set-Alias -Name 'rmgh' -Value 'Remove-GitRepository'
#EndRegion '.\Public\Aliases-MyDevTools\Remove-GitRepository.ps1' 10
#Region '.\Public\Aliases-MyDevTools\Remove-NodeModule.ps1' -1

function Remove-NodeModule {
    [OutputType([System.Void])]
    param()

    Join-Path -Path $PWD.ProviderPath -ChildPath 'node_modules' |
    Remove-DirectoryFast
}

New-Alias -Name 'rmnode' -Value 'Remove-NodeModule'
#EndRegion '.\Public\Aliases-MyDevTools\Remove-NodeModule.ps1' 10
#Region '.\Public\Aliases-PowerShell\Stop-PowerShellSession.ps1' -1

function Stop-PowerShellSession {
    exit
}

New-Alias -Name 'e' -Value 'Stop-PowerShellSession'
#EndRegion '.\Public\Aliases-PowerShell\Stop-PowerShellSession.ps1' 6
#Region '.\Public\ConvertTo-LossyWebp.ps1' -1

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
#EndRegion '.\Public\ConvertTo-LossyWebp.ps1' 98
#Region '.\Public\Copy-DirectoryStructure.ps1' -1

<#
.SYNOPSIS
Copies the folder structure of the specified directory to the current directory.

.PARAMETER LiteralPath
Specifies the path of the source directory to copy.

.NOTES
Prerequisite: Must be run on a Windows OS environment.
#>
function Copy-DirectoryStructure {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-StrictPath -LiteralPath $_ -PathType 'Container')) {
                    throw "The path '$($_)' does not exist."
                }

                $true
            })]
        [string]$LiteralPath
    )

    if (-not $IsWindows) {
        throw 'This function is supported only on Windows.'
    }

    [System.IO.DirectoryInfo]$targetDirectory = Get-Item -LiteralPath $LiteralPath -Force
    [string]$destDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath "_$($targetDirectory.Name)"

    if (Test-StrictPath -LiteralPath $destDirectoryFullName) {
        throw "The path '$($destDirectoryFullName)' is already in place."
    }

    if ($PSCmdlet.ShouldProcess($destDirectoryFullName, 'Create destination directory')) {
        $null = New-Item -Path $destDirectoryFullName -ItemType 'Directory' -Force
    }
    if ($PSCmdlet.ShouldProcess($destDirectoryFullName, "Copy empty directory structure from $($targetDirectory.FullName)")) {
        # https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/xcopy#parameter
        $null = &'xcopy.exe' '/E' '/T' $targetDirectory.FullName $destDirectoryFullName
    }
}

Set-Alias -Name 'cptree' -Value 'Copy-DirectoryStructure'
#EndRegion '.\Public\Copy-DirectoryStructure.ps1' 48
#Region '.\Public\Disable-SleepPrevention.ps1' -1

<#
.SYNOPSIS
Disables system sleep prevention.

.NOTES
Prerequisite: Must be run on a Windows OS environment.
#>
function Disable-SleepPrevention {
    [OutputType([System.Void])]
    param ()

    if (-not $IsWindows) {
        throw 'This function is supported only on Windows.'
    }
    if (-not ([System.Management.Automation.PSTypeName]'SleepBlocker').Type) {
        Add-Type -TypeDefinition @'
        using System;
        using System.Runtime.InteropServices;

        public class SleepBlocker {
            [DllImport("kernel32.dll", SetLastError = true)]
            public static extern uint SetThreadExecutionState(uint esFlags);

            public const uint ES_CONTINUOUS = 0x80000000;
            public const uint ES_SYSTEM_REQUIRED = 0x00000001;

            public static void Prevent() {
                SetThreadExecutionState(ES_CONTINUOUS | ES_SYSTEM_REQUIRED);
            }

            public static void Allow() {
                SetThreadExecutionState(ES_CONTINUOUS);
            }
        }
'@
    }

    [SleepBlocker]::Allow()
}
#EndRegion '.\Public\Disable-SleepPrevention.ps1' 40
#Region '.\Public\Enable-SleepPrevention.ps1' -1

<#
.SYNOPSIS
Enables system sleep prevention.

.NOTES
Prerequisite: Must be run on a Windows OS environment.
#>
function Enable-SleepPrevention {
    [OutputType([System.Void])]
    param ()

    if (-not $IsWindows) {
        throw 'This function is supported only on Windows.'
    }
    if (-not ([System.Management.Automation.PSTypeName]'SleepBlocker').Type) {
        Add-Type -TypeDefinition @'
        using System;
        using System.Runtime.InteropServices;

        public class SleepBlocker {
            [DllImport("kernel32.dll", SetLastError = true)]
            public static extern uint SetThreadExecutionState(uint esFlags);

            public const uint ES_CONTINUOUS = 0x80000000;
            public const uint ES_SYSTEM_REQUIRED = 0x00000001;

            public static void Prevent() {
                SetThreadExecutionState(ES_CONTINUOUS | ES_SYSTEM_REQUIRED);
            }

            public static void Allow() {
                SetThreadExecutionState(ES_CONTINUOUS);
            }
        }
'@
    }

    [SleepBlocker]::Prevent()
}
#EndRegion '.\Public\Enable-SleepPrevention.ps1' 40
#Region '.\Public\Export-ChocolateyPackageList.ps1' -1

<#
.SYNOPSIS
Exports the list of installed Chocolatey packages to a text file.
#>
function Export-ChocolateyPackageList {
    [OutputType([System.Void])]
    param ()

    if (-not(Test-CommandExists -Command 'choco')) {
        throw 'The command "choco" does not exist.'
    }

    [string]$exportTextName = (Get-Date -Format 'yyyy-MM-dd') + '_choco-list.txt'
    [string]$exportTextFullName = Join-Path -Path $PWD.ProviderPath -ChildPath $exportTextName

    if (Test-StrictPath -LiteralPath $exportTextFullName) {
        throw "The path '$($exportTextFullName)' is already in place."
    }

    [string[]]$packageNames = &'choco' 'list' '--limit-output' |
    ForEach-Object {
        [string]$packageName = ($_ -split '\|')[0]

        if ($packageName.StartsWith('chocolatey') -or
            $packageName.EndsWith('.portable') -or
            $packageName.EndsWith('.install')) {
            return
        }

        $packageName
    }

    if ($null -eq $packageNames -or $packageNames.Count -eq 0) {
        throw 'No installed packages found to export.'
    }

    Set-Content -Value $packageNames -LiteralPath $exportTextFullName -Encoding 'utf8NoBOM'
}
#EndRegion '.\Public\Export-ChocolateyPackageList.ps1' 39
#Region '.\Public\Export-JSON.ps1' -1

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
#EndRegion '.\Public\Export-JSON.ps1' 56
#Region '.\Public\Import-JSON.ps1' -1

<#
.SYNOPSIS
Imports a JSON file as a hashtable.

.PARAMETER LiteralPath
Specifies the path to the JSON file to import.
#>
function Import-Json {
    [OutputType([hashtable])]
    param (
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-StrictPath -LiteralPath $_)) {
                    throw "The path '$($_)' does not exist."
                }
                if (Test-StrictPath -LiteralPath $_ -PathType 'Container') {
                    throw "The path '$($_)' is a directory."
                }
                if (-not ([System.IO.Path]::GetExtension($_) -in '.json', '.jsonc')) {
                    throw "The file '$($_)' must have a .json or .jsonc extension."
                }

                $true
            })]
        [string]$LiteralPath
    )
    process {
        Get-Content -LiteralPath $LiteralPath -Raw |
        ConvertFrom-Json -AsHashtable
    }
}
#EndRegion '.\Public\Import-JSON.ps1' 33
#Region '.\Public\Initialize-GitRepository.ps1' -1

<#
.SYNOPSIS
Initializes a git repository in the current directory.

.PARAMETER UseNode
Specifies whether to add a gitignore file for Node.js projects.
#>
function Initialize-GitRepository {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param(
        [switch]$UseNode
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$gitignoreFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.gitignore'
    [string]$templateGitignoreName = $UseNode ? 'OS_Node.gitignore' : 'OS.gitignore'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container') {
        throw 'Git repository is already in place.'
    }

    if ($PSCmdlet.ShouldProcess($gitignoreFullName, "Create .gitignore from '$($templateGitignoreName)' (overwrite if it exists)")) {
        Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $templateGitignoreName |
        Copy-Item -Destination $gitignoreFullName -Force
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Initialize Git repository')) {
        &'git' 'init'
        &'git' 'add' '--' $gitignoreFullName
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create initial commit')) {
        &'git' 'commit' '-m' 'chore: initial commit'

    }
}

Set-Alias -Name 'ginit' -Value 'Initialize-GitRepository'
#EndRegion '.\Public\Initialize-GitRepository.ps1' 41
#Region '.\Public\Initialize-NextJsProject.ps1' -1

<#
.SYNOPSIS
Adds required packages to a Next.js project.
Ensures that "bun" is installed on your system beforehand and
execute the command "bun create next-app@latest" to create the project before calling this function.
Otherwise, this function will throw an error.

.PARAMETER DeployToGitHubPages
Specifies whether to deploy the site using GitHub Pages.

.NOTES
Prerequisite:
  - Bun
#>
function Initialize-NextJsProject {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$DeployToGitHubPages
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'
    [string]$bunLockFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'bun.lock'
    [string]$tsConfigJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'tsconfig.json'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }
    if (-not (Test-GitClean)) {
        throw 'Git working tree or staging area must not contain any uncommitted changes.'
    }
    if (-not (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container')) {
        throw 'Git repository must be initialized.'
    }
    if (-not(Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf')) {
        throw "The path '$($packageJsonFullName)' does not exist."
    }
    if (-not (Test-StrictPath -LiteralPath $bunLockFullName -PathType 'Leaf')) {
        throw "The path '$($bunLockFullName)' does not exist."
    }
    if (-not (Test-StrictPath -LiteralPath $tsConfigJsonFullName -PathType 'Leaf')) {
        throw "The path '$($tsConfigJsonFullName)' does not exist."
    }

    [hashtable]$tsConfig = Import-Json -LiteralPath $tsConfigJsonFullName
    [hashtable]$strictCompilerOptions = @{
        <# Type Checking #>
        'allowUnreachableCode'               = $false
        'allowUnusedLabels'                  = $false
        'exactOptionalPropertyTypes'         = $true
        'noFallthroughCasesInSwitch'         = $true
        'noImplicitOverride'                 = $true
        'noImplicitReturns'                  = $true
        'noPropertyAccessFromIndexSignature' = $true
        'noUncheckedIndexedAccess'           = $true
        'noUnusedLocals'                     = $true
        'noUnusedParameters'                 = $true
        <# Modules #>
        'noUncheckedSideEffectImports'       = $true
        <# Interop Constraints #>
        'erasableSyntaxOnly'                 = $true
        'forceConsistentCasingInFileNames'   = $true
        'verbatimModuleSyntax'               = $true
        <# Language and Environment #>
        'useDefineForClassFields'            = $true
        <# Projects #>
        'tsBuildInfoFile'                    = './node_modules/.tmp/tsconfig.tsbuildinfo'
    }

    <# .gitignore #>
    # Replace the gitignore created by "create-next-app" with a custom gitignore
    # that combines rules for Windows, macOS, Linux, Node, and Next.js.
    [string]$gitIgnoreFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.gitignore'
    [string]$gitIgnoreTemplateName = 'OS_Node_Nextjs.gitignore'
    if ($PSCmdlet.ShouldProcess($gitIgnoreFullName, "Overwrite Next.js .gitignore from '$($gitIgnoreTemplateName)' (broader rules)")) {
        Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $gitIgnoreTemplateName |
        Copy-Item -Destination $gitIgnoreFullName -Force
    }

    <# globals.d.ts #>
    # Add globals.d.ts so layout.tsx can import "./global.css" without TypeScript errors.
    [string]$globalsDTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'globals.d.ts'
    if ($PSCmdlet.ShouldProcess($globalsDTsFullName, 'Create globals.d.ts')) {
        Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'globals.d.ts' |
        Copy-Item -Destination $globalsDTsFullName -Force
    }

    <# tsconfig.json #>
    $tsConfig['compilerOptions'] ??= @{}
    foreach ($key in $strictCompilerOptions.Keys) {
        $tsConfig['compilerOptions'][$key] = $strictCompilerOptions[$key]
    }
    if ($PSCmdlet.ShouldProcess($tsConfigJsonFullName, 'Add stricter compiler options to tsconfig.json')) {
        Export-Json -LiteralPath $tsConfigJsonFullName -Hashtable $tsConfig
    }

    Install-EsLint -Environment 'Next'
    Install-Vitest
    Initialize-VsCodeSetting -Environment 'Frontend'
    if ($DeployToGitHubPages) {
        [string]$workflowsDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.github' 'workflows'
        [string]$workflowYmlName = 'deploy-github-pages.yml'
        [string]$workflowYmlFullName = Join-Path -Path $workflowsDirectoryFullName -ChildPath $workflowYmlName

        if ($PSCmdlet.ShouldProcess($workflowsDirectoryFullName, 'Create GitHub Actions workflows directory')) {
            $null = New-Item -Path $workflowsDirectoryFullName -ItemType 'Directory' -Force
        }
        if ($PSCmdlet.ShouldProcess($workflowYmlFullName, "Create '$($workflowYmlName)' (overwrite if it exists)")) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $workflowYmlName |
            Copy-Item -Destination $workflowYmlFullName -Force
        }
        # Remove the preview script because GitHub Pages only serves static exports.
        if ($PSCmdlet.ShouldProcess($packageJsonFullName, "Remove 'preview' script from package.json")) {
            Remove-NpmScript -ScriptName 'preview'
        }
    }

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create setup commit')) {
        &'git' 'add' '--' '.'
        &'git' 'commit' '-m' 'chore(scaffold): Next.js setup enhancements'
    }

    Write-Host -Object '✅ Setup complete: Next.js project is now ready!' -ForegroundColor 'Green'
}
#EndRegion '.\Public\Initialize-NextJsProject.ps1' 129
#Region '.\Public\Initialize-ViteProject.ps1' -1

<#
.SYNOPSIS
Adds required packages to a Vite project.
Ensures that "bun" is installed on your system beforehand.
Otherwise, this function will throw an error.

.PARAMETER UseReact
Specifies whether to set up React support.

.PARAMETER DeployToGitHubPages
Specifies whether to deploy the site using GitHub Page.

.NOTES
Prerequisite:
  - Bun
#>
function Initialize-ViteProject {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$UseReact,
        [switch]$DeployToGitHubPages
    )

    [string]$gitDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.git'
    [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'
    [string]$bunLockFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'bun.lock'

    if (-not (Test-CommandExists -Command 'git')) {
        throw 'The command "git" does not exist.'
    }
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }
    if (Test-StrictPath -LiteralPath $gitDirectoryFullName -PathType 'Container') {
        throw 'Git repository is already in place.'
    }
    # Ensure "TypeScript + React Compiler (Rolldown)" is selected for React projects.
    if ($UseReact) {
        [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
        [bool]$hasBabelPluginReactCompiler = $package.ContainsKey('devDependencies') -and $package['devDependencies'].ContainsKey('babel-plugin-react-compiler')

        if (-not $hasBabelPluginReactCompiler) {
            throw 'The package "babel-plugin-react-compiler" was not found. Select "TypeScript + React Compiler (Rolldown)" in "Select a variant" when initializing Vite.'
        }
    }

    Initialize-GitRepository -UseNode
    if (-not (Test-StrictPath -LiteralPath $bunLockFullName -PathType 'Leaf')) {
        if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install npm packages')) {
            &'bun' 'install'
        }
    }
    # Add the "@/ -> ./src" alias and Tailwind @import to the Vite config and CSS.
    if ($UseReact) {
        [string]$viteConfigTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'vite.config.ts'
        [string]$indexCssFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'src' 'index.css'

        if ($PSCmdlet.ShouldProcess($viteConfigTsFullName, 'Overwrite vite.config.ts configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-react.config.ts' |
            Copy-Item -Destination $viteConfigTsFullName -Force
        }
        if ($PSCmdlet.ShouldProcess($indexCssFullName, 'Overwrite index.css configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-react-index.css' |
            Copy-Item -Destination $indexCssFullName -Force
        }
    }
    else {
        [string]$viteConfigTsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'vite.config.ts'
        [string]$styleCssFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'src' 'style.css'

        if ($PSCmdlet.ShouldProcess($viteConfigTsFullName, 'Overwrite vite.config.ts configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite.config.ts' |
            Copy-Item -Destination $viteConfigTsFullName -Force
        }
        if ($PSCmdlet.ShouldProcess($styleCssFullName, 'Overwrite style.css configured for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'vite-style.css' |
            Copy-Item -Destination $styleCssFullName -Force
        }
    }
    Install-TypeScript -Environment ($UseReact ? 'ViteReact' : 'Vite')
    Install-EsLint -Environment ($UseReact ? 'ViteReact' : 'Vite')
    Install-Vitest
    Install-TailwindCss -IsVite
    Initialize-VsCodeSetting -Environment 'Frontend'
    Add-NpmScript -NameToScript @{
        'dev'     = 'vite --open'
        'preview' = 'vite preview --open'
    }
    if ($DeployToGitHubPages) {
        [string]$workflowsDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.github' 'workflows'
        [string]$workflowYmlName = 'deploy-github-pages.yml'
        [string]$workflowYmlFullName = Join-Path -Path $workflowsDirectoryFullName -ChildPath $workflowYmlName

        if ($PSCmdlet.ShouldProcess($workflowsDirectoryFullName, 'Create GitHub Actions workflows directory')) {
            $null = New-Item -Path $workflowsDirectoryFullName -ItemType 'Directory' -Force
        }
        if ($PSCmdlet.ShouldProcess($workflowYmlFullName, "Create '$($workflowYmlName)' file (overwrite if it exists)")) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $workflowYmlName |
            Copy-Item -Destination $workflowYmlFullName -Force
        }
    }

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Create setup commit')) {
        &'git' 'add' '--' '.'
        &'git' 'commit' '-m' 'chore(scaffold): Vite project setup'
    }

    Write-Host -Object '✅ Setup complete: Vite project is now ready!' -ForegroundColor 'Green'
}
#EndRegion '.\Public\Initialize-ViteProject.ps1' 111
#Region '.\Public\Initialize-VsCodeSetting.ps1' -1

<#
.SYNOPSIS
Adds VS Code settings and extensions for the specified environment to the .vscode directory.

.PARAMETER Environment
Specifies the target environment:
- Frontend
- PowerShell
#>
function Initialize-VsCodeSetting {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('Frontend', 'PowerShell')]
        [string]$Environment
    )

    [string]$vscodeDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.vscode'
    [string]$settingsJsonFullName = Join-Path -Path $vscodeDirectoryFullName -ChildPath 'settings.json'
    [string]$extensionsJsonFullName = Join-Path -Path $vscodeDirectoryFullName -ChildPath 'extensions.json'
    [hashtable]$settings = @{
        <# General #>
        'editor.codeActionsOnSave'     = @{
            'source.sort.json' = 'always'
        }
        'editor.formatOnSave'          = $true
        'files.autoGuessEncoding'      = $true
        'files.insertFinalNewline'     = $true
        'files.trimFinalNewlines'      = $true
        'files.trimTrailingWhitespace' = $true
        <# Markdown #>
        '[markdown]'                   = @{
            'files.trimTrailingWhitespace' = $false
        }
    }
    [hashtable]$extensions = $null

    if (Test-StrictPath -LiteralPath $settingsJsonFullName -PathType 'Leaf') {
        throw 'VS Code settings are already in place.'
    }
    if (Test-StrictPath -LiteralPath $extensionsJsonFullName -PathType 'Leaf') {
        throw 'VS Code recommended extensions are already in place.'
    }

    switch ($Environment) {
        'Frontend' {
            <# General #>
            $settings['editor.codeActionsOnSave'] = @{
                'source.addMissingImports.ts' = 'always'
                'source.removeUnused.ts'      = 'always'
                'source.removeUnusedImports'  = 'always'
                'source.sort.json'            = 'always'
            }
            $settings += @{
                <# Web #>
                'editor.defaultFormatter'                     = 'oxc.oxc-vscode'
                'editor.tabSize'                              = 2
                <# HTML #>
                'editor.linkedEditing'                        = $true
                <# TypeScript/JavaScript #>
                'js/ts.preferences.preferTypeOnlyAutoImports' = $true
                'js/ts.updateImportsOnFileMove.enabled'       = 'always'
            }
            $extensions = @{
                'recommendations' = @(
                    'dbaeumer.vscode-eslint'
                    'oxc.oxc-vscode'
                )
            }
        }
        'PowerShell' {
            $settings += @{
                <# PowerShell #>
                'powershell.codeFormatting.autoCorrectAliases' = $true
                'powershell.codeFormatting.useCorrectCasing'   = $true
                'powershell.codeFormatting.useConstantStrings' = $true
                '[powershell]'                                 = @{
                    'files.encoding' = 'utf8bom'
                }
            }
            $extensions = @{
                'recommendations' = @(
                    'ms-vscode.powershell'
                )
            }
        }
    }
    if ($PSCmdlet.ShouldProcess($vscodeDirectoryFullName, 'Create .vscode directory')) {
        $null = New-Item -Path $vscodeDirectoryFullName -ItemType 'Directory' -Force
    }
    if ($PSCmdlet.ShouldProcess($settingsJsonFullName, 'Create .vscode/settings.json')) {
        Export-Json -LiteralPath $settingsJsonFullName -Hashtable $settings
    }
    if ($PSCmdlet.ShouldProcess($extensionsJsonFullName, 'Create .vscode/extensions.json')) {
        Export-Json -LiteralPath $extensionsJsonFullName -Hashtable $extensions
    }
}
#EndRegion '.\Public\Initialize-VsCodeSetting.ps1' 99
#Region '.\Public\Install-ESLint.ps1' -1

<#
.SYNOPSIS
Adds ESLint and its configuration to the current directory.

.PARAMETER Environment
Specifies the target environment:
- Bun
- Vite (uses the browser configuration)
- ViteReact
- Next

.NOTES
Prerequisite:
  - Bun
#>
function Install-EsLint {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('Bun', 'Vite', 'ViteReact', 'Next')]
        [string]$Environment
    )

    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }

    [string]$eslintConfigMjsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'eslint.config.mjs'
    [hashtable]$eslintConfigTemplates = @{
        'Bun'       = 'eslint-bun.config.mjs'
        'Vite'      = 'eslint-browser-vite.config.mjs'
        'ViteReact' = 'eslint-browser-vite-react.config.mjs'
        'Next'      = 'eslint-browser-next.config.mjs'
    }
    [string[]]$devDependencies = @(
        '@e18e/eslint-plugin'
        '@eslint/json'
        '@vitest/eslint-plugin'
        'eslint-config-prettier'
        'eslint-plugin-jsdoc'
        'eslint-plugin-perfectionist'
        'eslint-plugin-regexp'
        'eslint-plugin-security'
        'eslint-plugin-tsdoc'
        # eslint-plugin-unicorn@>=66.0.0 requires eslint@>=10.4.0.
        # Since eslint-config-airbnb-extended@^3 depends on eslint@^9,
        # we stick to eslint-plugin-unicorn@^65 for compatibility.
        'eslint-plugin-unicorn@^65'
        'globals'

        # Peer dependencies managed by eslint-config-airbnb-extended
        # (Review and update these locks when bumping major versions)
        '@eslint/js@^9'
        'eslint@^9'
        'eslint-config-airbnb-extended@^3'
    )

    if ($Environment -in 'ViteReact', 'Next') {
        $devDependencies += @(
            'eslint-plugin-react-hooks'
            'eslint-plugin-react-refresh'
            'eslint-plugin-tailwindcss'
            'eslint-plugin-testing-library'
        )
    }
    switch ($Environment) {
        'ViteReact' {
            [string]$eslintConfigJsFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'eslint.config.js'

            if (Test-StrictPath -LiteralPath $eslintConfigJsFullName -PathType 'Leaf') {
                if ($PSCmdlet.ShouldProcess($eslintConfigJsFullName, 'Remove eslint.config.js to replace it with eslint.config.mjs')) {
                    Remove-Item -LiteralPath $eslintConfigJsFullName
                }
            }
        }
        'Next' {
            [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'

            if (-not(Test-StrictPath -LiteralPath $packageJsonFullName -PathType)) {
                throw "The path '$($packageJsonFullName)' does not exist."
            }

            [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
            [bool]$shouldRemoveNextJsLintConfig = $package.ContainsKey('scripts') -and $package['scripts'].ContainsKey('lint')

            if ($shouldRemoveNextJsLintConfig) {
                if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Remove "eslint-config-next" package')) {
                    &'bun' 'rm' 'eslint-config-next'
                }
            }
        }
    }
    Add-NpmScript -NameToScript @{
        'lint' = 'eslint . --cache'
    }
    if ($PSCmdlet.ShouldProcess($eslintConfigMjsFullName, "Create eslint.config.mjs from '$($eslintConfigTemplates[$Environment])'")) {
        Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, $eslintConfigTemplates[$Environment] |
        Copy-Item -Destination $eslintConfigMjsFullName -Force
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install ESLint packages')) {
        &'bun' 'add' '-D' @devDependencies
    }
}
#EndRegion '.\Public\Install-ESLint.ps1' 105
#Region '.\Public\Install-React.ps1' -1

<#
.SYNOPSIS
Adds React and React DOM to the current directory.

.NOTES
Prerequisite:
  - Bun
#>
function Install-React {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param ()

    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }

    [string[]]$dependencies = @(
        'react'
        'react-dom'
    )
    [string[]]$devDependencies = @(
        '@types/react'
        '@types/react-dom'
    )

    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install React packages')) {
        &'bun' 'add' @dependencies
        &'bun' 'add' '-D' @devDependencies
    }
}
#EndRegion '.\Public\Install-React.ps1' 32
#Region '.\Public\Install-TailwindCss.ps1' -1

<#
.SYNOPSIS
Adds Tailwind CSS to the current directory.

.PARAMETER IsVite
Specifies whether the project uses Vite.

.NOTES
Prerequisite:
  - Bun
#>
function Install-TailwindCss {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$IsVite
    )

    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }

    [string[]]$devDependencies = @(
        'tailwindcss'
    )

    if ($IsVite) {
        $devDependencies += '@tailwindcss/vite'
    }
    else {
        [string]$srcDirectoryFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'src'
        [string]$postCssConfigFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'postcss.config.mjs'
        [string]$styleCssFullName = Join-Path -Path $srcDirectoryFullName -ChildPath 'style.css'

        $devDependencies += @(
            '@tailwindcss/postcss'
            'postcss'
            'postcss-load-config'
        )
        if ($PSCmdlet.ShouldProcess($srcDirectoryFullName, 'Create src directory for style.css')) {
            $null = New-Item -Path $srcDirectoryFullName -ItemType 'Directory' -Force
        }
        if ($PSCmdlet.ShouldProcess($postCssConfigFullName, 'Create postcss.config.mjs for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'postcss.config.mjs' |
            Copy-Item -Destination $postCssConfigFullName -Force
        }
        if ($PSCmdlet.ShouldProcess($styleCssFullName, 'Create style.css for Tailwind CSS')) {
            Join-Path -Path $PSScriptRoot -ChildPath 'Templates', $MyInvocation.MyCommand.Name, 'style.css' |
            Copy-Item -Destination $styleCssFullName -Force
        }
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install Tailwind CSS packages')) {
        &'bun' 'add' '-D' @devDependencies
    }
}
#EndRegion '.\Public\Install-TailwindCss.ps1' 56
#Region '.\Public\Install-TypeScript.ps1' -1

<#
.SYNOPSIS
Adds TypeScript and its settings to the current directory.

.PARAMETER Environment
Exactly one environment must be selected:
- Bun
- Vite
- ViteReact

.NOTES
Prerequisite:
  - Bun
#>
function Install-TypeScript {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('Bun', 'Vite', 'ViteReact')]
        [string]$Environment
    )

    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }

    [string]$tsConfigJsonName = 'tsconfig.json'
    [hashtable]$tsConfig = @{
        # https://www.typescriptlang.org/tsconfig
        'include'         = @(
            'src'
        )
        'compilerOptions' = @{
            <# Type Checking #>
            'allowUnreachableCode'               = $false
            'allowUnusedLabels'                  = $false
            'exactOptionalPropertyTypes'         = $true
            'noFallthroughCasesInSwitch'         = $true
            'noImplicitOverride'                 = $true
            'noImplicitReturns'                  = $true
            'noPropertyAccessFromIndexSignature' = $true
            'noUncheckedIndexedAccess'           = $true
            'noUnusedLocals'                     = $true
            'noUnusedParameters'                 = $true
            'strict'                             = $true
            <# Modules #>
            'noUncheckedSideEffectImports'       = $true
            'resolveJsonModule'                  = $true
            <# Emit #>
            'noEmit'                             = $true
            <# Interop Constraints #>
            'erasableSyntaxOnly'                 = $true
            'esModuleInterop'                    = $true
            'forceConsistentCasingInFileNames'   = $true
            'isolatedModules'                    = $true
            'verbatimModuleSyntax'               = $true
            <# Language and Environment #>
            'useDefineForClassFields'            = $true
            <# Projects #>
            'incremental'                        = $true
            'tsBuildInfoFile'                    = './node_modules/.tmp/tsconfig.tsbuildinfo'
            <# Completeness #>
            'skipLibCheck'                       = $true
        }
    }
    [hashtable]$compilerOptionsTemplates = @{
        'Bun'       = @{
            'module'           = 'Preserve'
            'moduleResolution' = 'bundler'
            'types'            = @('bun')
            'lib'              = @('ESNext')
            'moduleDetection'  = 'force'
            'target'           = 'ESNext'
        }
        'Vite'      = @{
            'module'           = 'ESNext'
            'moduleResolution' = 'bundler'
            'paths'            = @{
                '@/*' = @(
                    './src/*'
                )
            }
            'types'            = @('vite/client')
            'lib'              = @(
                'ES2023'
                'DOM'
                'DOM.Iterable'
            )
            'moduleDetection'  = 'force'
            'target'           = 'ES2023'
        }
        'ViteReact' = @{
            'tsBuildInfoFile' = './node_modules/.tmp/tsconfig.app.tsbuildinfo'
            'jsx'             = 'react-jsx'
        }
    }
    [string[]]$devDependencies = @(
        'typescript'
    )

    if ($Environment -eq 'Bun') {
        $devDependencies += '@types/bun'
    }
    if ($Environment -eq 'ViteReact') {
        $tsConfigJsonName = 'tsconfig.app.json'
        # Overwrite Vite compilerOptions with ViteReact one later.
        foreach ($key in $compilerOptionsTemplates['Vite'].Keys) {
            $tsConfig['compilerOptions'][$key] = $compilerOptionsTemplates['Vite'][$key]
        }
    }
    foreach ($key in $compilerOptionsTemplates[$Environment].Keys) {
        $tsConfig['compilerOptions'][$key] = $compilerOptionsTemplates[$Environment][$key]
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install TypeScript packages')) {
        &'bun' 'add' '-D' @devDependencies
    }
    if ($PSCmdlet.ShouldProcess($tsConfigJsonName, "Create $($tsConfigJsonName) (overwrite if it exists)")) {
        Join-Path -Path $PWD.ProviderPath -ChildPath $tsConfigJsonName |
        Export-Json -Hashtable $tsConfig
    }
}
#EndRegion '.\Public\Install-TypeScript.ps1' 123
#Region '.\Public\Install-Vitest.ps1' -1

<#
.SYNOPSIS
Adds Vitest to the current directory and creates npm scripts for running tests and coverage.

.NOTES
Prerequisite:
  - Bun
#>
function Install-Vitest {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param()

    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" does not exist.'
    }

    [string[]]$devDependencies = @(
        '@vitest/coverage-v8'
        'vitest'
    )

    Add-NpmScript -NameToScript @{
        'test'     = 'vitest'
        'coverage' = 'vitest run --coverage'
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install Vitest packages')) {
        &'bun' 'add' '-D' @devDependencies
    }
}
#EndRegion '.\Public\Install-Vitest.ps1' 31
#Region '.\Public\Invoke-ComputerSleep.ps1' -1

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
#EndRegion '.\Public\Invoke-ComputerSleep.ps1' 42
#Region '.\Public\Remove-DirectoryFast.ps1' -1

<#
.SYNOPSIS
Quickly removes the specified directory using Robocopy.

.PARAMETER LiteralPath
Specifies the directory whose contents will be removed.

.NOTES
Prerequisite: Must be run on a Windows OS environment.
#>
function Remove-DirectoryFast {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    [OutputType([System.Void])]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-StrictPath -LiteralPath $_)) {
                    throw "The path '$($_)' does not exist."
                }
                if (Test-StrictPath -LiteralPath $_ -PathType 'Leaf') {
                    throw "The path '$($_)' is a file."
                }
                if ($null -eq (Get-Item -LiteralPath $_ -Force).Parent) {
                    throw "Refusing to remove drive root '$($_)'."
                }

                $true
            })]
        [string]$LiteralPath
    )
    process {
        if (-not $IsWindows) {
            throw 'This function is supported only on Windows.'
        }

        [System.IO.DirectoryInfo]$targetDirectory = Get-Item -LiteralPath $LiteralPath -Force
        [string]$EmptyDirectoryFullName = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath ([System.Guid]::NewGuid())
        [bool]$isCurrentInTarget = $PWD.ProviderPath -ieq $targetDirectory.FullName -or
        $PWD.ProviderPath.StartsWith($targetDirectory.FullName + [System.IO.Path]::DirectorySeparatorChar)

        if ($isCurrentInTarget) {
            if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, "Change location to '$($targetDirectory.Parent.FullName)' to avoid file locks")) {
                Set-Location -LiteralPath $targetDirectory.Parent.FullName
            }
        }

        if ($PSCmdlet.ShouldProcess($targetDirectory.FullName, 'Remove all contents of directory')) {
            Enable-SleepPrevention
            try {
                $null = New-Item -Path $EmptyDirectoryFullName -ItemType 'Directory' -Force
                $null = &'Robocopy.exe' $EmptyDirectoryFullName $targetDirectory.FullName '/MIR' '/NJH' '/NJS' '/NP' '/NS' '/NC' '/NFL' '/NDL'
                if ($LASTEXITCODE -ge 8) {
                    throw "Robocopy failed with exit code '$($LASTEXITCODE)'."
                }
                Remove-Item -LiteralPath $targetDirectory.FullName -Recurse -Force
            }
            finally {
                Remove-Item -LiteralPath $EmptyDirectoryFullName -Recurse -Force -ErrorAction 'SilentlyContinue'
                Disable-SleepPrevention
            }
        }
    }
}

New-Alias -Name 'rmdirf' -Value 'Remove-DirectoryFast'
#EndRegion '.\Public\Remove-DirectoryFast.ps1' 67
#Region '.\Public\Remove-NpmScript.ps1' -1

<#
.SYNOPSIS
Removes the specified npm script from package.json.

.PARAMETER ScriptName
Specifies the name of npm script to remove.
#>
function Remove-NpmScript {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrWhiteSpace()]
        [string]$ScriptName
    )
    process {
        [string]$packageJsonFullName = Join-Path -Path $PWD.ProviderPath -ChildPath 'package.json'

        if (-not (Test-StrictPath -LiteralPath $packageJsonFullName -PathType 'Leaf')) {
            throw "The path '$($packageJsonFullName)' does not exist."
        }

        [hashtable]$package = Import-Json -LiteralPath $packageJsonFullName
        [boolean]$hasScript = $package.ContainsKey('scripts') -and $package['scripts'].ContainsKey($ScriptName)

        if (-not $hasScript) {
            throw "The npm script '$($ScriptName)' does not exist."
        }

        $package['scripts'].Remove($ScriptName)
        if ($package['scripts'].Count -eq 0) {
            $package.Remove('scripts')
        }
        if ($PSCmdlet.ShouldProcess($packageJsonFullName, "Remove npm script: '$($ScriptName)'")) {
            Export-Json -LiteralPath $packageJsonFullName -Hashtable $package
        }
    }
}
#EndRegion '.\Public\Remove-NpmScript.ps1' 39
#Region '.\Public\Rename-FileExtension.ps1' -1

<#
.SYNOPSIS
Renames file extensions to a new one.

.PARAMETER OldExtension
Specifies the file extension to replace (without the leading dot).

.PARAMETER NewExtension
Specifies the new file extension (without the leading dot).

.PARAMETER Recurse
Specifies whether to rename matching files recursively.
#>
function Rename-FileExtension {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if ($_ -like '*.*') {
                    throw "Omit the leading dot from the extension '$($_)'."
                }

                $true
            })]
        [string]$OldExtension,
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if ($_ -like '*.*') {
                    throw "Omit the leading dot from the extension '$($_)'."
                }

                $true
            })]
        [string]$NewExtension,
        [switch]$Recurse
    )

    [System.IO.FileInfo[]]$targetFiles = Get-ChildItem -File -Filter "*.$($OldExtension)" -Recurse:$Recurse

    foreach ($targetFile in $targetFiles) {
        [string]$newFileName = $targetFile.BaseName + '.' + $NewExtension

        if ($PSCmdlet.ShouldProcess($targetFile.FullName, "Rename to $($newFileName)")) {
            Rename-Item -LiteralPath $targetFile.FullName -NewName $newFileName
        }
    }
}

Set-Alias -Name 'renext' -Value 'Rename-FileExtension'
#EndRegion '.\Public\Rename-FileExtension.ps1' 53
#Region '.\Public\Rename-ItemsToSequential.ps1' -1

<#
.SYNOPSIS
Safely renames all files and directories within a specified target directory into sequential numbers.

.PARAMETER LiteralPath
Specifies the literal path to the target directory. Root drives (e.g., C:\) are prohibited via validation to prevent catastrophic bulk operations.

.NOTES
Automatically relocates the current working directory ($PWD) if it resides within or at the target directory tree to prevent file locks.
#>
function Rename-ItemsToSequential {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [ValidateScript({
                if (-not (Test-StrictPath -LiteralPath $_)) {
                    throw "The path '$($_)' does not exist."
                }
                if (Test-StrictPath -LiteralPath $_ -PathType 'Leaf') {
                    throw "The path '$($_)' is a file."
                }
                if ($null -eq (Get-Item -LiteralPath $_ -Force).Parent) {
                    throw 'Root drives are not allowed to prevent catastrophic bulk operations.'
                }

                $true
            })]
        [string]$LiteralPath
    )

    [System.IO.DirectoryInfo]$targetDirectory = Get-Item -LiteralPath $LiteralPath -Force
    [bool]$isCurrentInTarget = $PWD.ProviderPath -ieq $targetDirectory.FullName -or
    $PWD.ProviderPath.StartsWith($targetDirectory.FullName + [System.IO.Path]::DirectorySeparatorChar)

    if ($isCurrentInTarget) {
        if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, "Change location to $($targetDirectory.Parent.FullName) to avoid file locks")) {
            Set-Location -LiteralPath $targetDirectory.Parent.FullName
        }
    }

    Enable-SleepPrevention
    try {
        # 1. Rename files with sequential numbers.
        [System.IO.FileInfo[]]$files = Get-ChildItem -LiteralPath $targetDirectory.FullName -File -Recurse
        [int]$fileIndex = 1

        foreach ($file in $files) {
            do {
                [string]$newName = $fileIndex.ToString()
                [string]$newFullName = Join-Path -Path $file.DirectoryName -ChildPath $newName

                $fileIndex += 1
            } while (Test-StrictPath -LiteralPath $newFullName)
            if ($PSCmdlet.ShouldProcess($file.FullName, "Rename file to $($newName)")) {
                Rename-Item -LiteralPath $file.FullName -NewName $newName
            }
        }

        # 2. Sort folders by depth in descending order and rename them with sequential numbers.
        [char[]]$pathSeparators = @(
            [System.IO.Path]::DirectorySeparatorChar
            [System.IO.Path]::AltDirectorySeparatorChar
        )
        [System.IO.DirectoryInfo[]]$directories = Get-ChildItem -LiteralPath $targetDirectory.FullName -Directory -Recurse |
        Sort-Object -Property {
            ($_.FullName.Split($pathSeparators, [System.StringSplitOptions]::RemoveEmptyEntries)).Count
        } -Descending
        [int]$dirIndex = 1

        foreach ($directory in $directories) {
            do {
                [string]$newName = "d_$dirIndex"
                [string]$newFullName = Join-Path -Path $directory.Parent.FullName -ChildPath $newName

                $dirIndex += 1
            } while (Test-StrictPath -LiteralPath $newFullName)
            if ($PSCmdlet.ShouldProcess($directory.FullName, "Rename directory to $($newName)")) {
                Rename-Item -LiteralPath $directory.FullName -NewName $newName
            }
        }

        # 3. Finally, rename the root folder itself.
        do {
            [string]$newName = "d_$dirIndex"
            [string]$newFullName = Join-Path -Path $targetDirectory.Parent.FullName -ChildPath $newName

            $dirIndex += 1
        } while (Test-StrictPath -LiteralPath $newFullName)
        if ($PSCmdlet.ShouldProcess($targetDirectory.FullName, "Rename root directory to $($newName)")) {
            Rename-Item -LiteralPath $targetDirectory.FullName -NewName $newName
        }
    }
    finally {
        Disable-SleepPrevention
    }
}
#EndRegion '.\Public\Rename-ItemsToSequential.ps1' 98
#Region '.\Public\Start-MicrosoftRewardsSearch.ps1' -1

<#
.SYNOPSIS
Automates Bing searches in Microsoft Edge to earn Microsoft Rewards points.

.PARAMETER IsMax120Points
Specifies whether to run extended searches to aim for up to 120 points.

.NOTES
Prerequisites:
- Must be run on a Windows OS environment.
- Must open Microsoft Edge and log-in to your Microsoft account beforehand to earn rewards.

Important Note:
- Passing the target URL directly via "Start-Process 'microsoft-edge:https://...'" failed to earn reward points;
  therefore, the script uses "about:blank" first and performs a search via the address bar (Ctrl + L) and clipboard paste.
- Do not operate the PC (keyboard/mouse) while the function is running, as it uses SendKeys to simulate input.
#>
function Start-MicrosoftRewardsSearch {
    [OutputType([System.Void])]
    param (
        [switch]$IsMax120Points
    )

    if (-not $IsWindows) {
        throw 'This function is supported only on Windows.'
    }
    if (-not (Get-Process -Name 'msedge' -ErrorAction 'SilentlyContinue')) {
        throw 'Microsoft Edge is not running.'
    }

    [string]$progressActivityName = 'Microsoft Rewards Automation'
    [string[]]$keywords = @(
        '近くのレストラン'
        '近くのコンサート'
        '天気'
        'レンタカー'
        'フライト'
        '空港駐車場'
        'クルーズ'
        'オールインクルーシブリゾート'
        'ジュエリー'
        'クレジットカード スコア'
        '当座預金口座 普通預金口座 違い'
        '個人ローン 学生ローン 違い'
        '保険'
        '携帯電話'
        '花 配達'
        '家庭 アップグレード'
        'インターネット オプション'
        'Netflix'
        'Amazon'
        'Minecraft'
    )
    [int]$progressCount = 0
    $wshell = New-Object -ComObject WScript.Shell

    if ($IsMax120Points) {
        $keywords += [string[]]@(
            'プログラミング 勉強法'
            'TypeScript 入門'
            'PowerShell スクリプト'
            'React Hooks 使い方'
            'Tailwind CSS チートシート'
            'GitHub Actions とは'
            'VSCode 拡張機能 おすすめ'
            'Next.js App Router'
            'Linux コマンド 一覧'
            'Docker 基礎知識'
            'Git コマンド 基本'
            'Node.js インストール'
            'Python 入門'
            'SQL 基礎'
            'REST API とは'
            'JSON 形式'
            'Vite ビルド'
            'ESLint 設定'
            'ソフトウェア設計'
            'API 設計 ベストプラクティス'
        )
    }
    $keywords = Get-Random -InputObject $keywords -Shuffle

    Add-Type -AssemblyName 'System.Windows.Forms'
    Start-Process -FilePath 'microsoft-edge:about:blank'
    try {
        foreach ($keyword in $keywords) {
            $progressCount += 1
            [int]$progressPercent = [System.Math]::Round(($progressCount / $keywords.Count) * 100, [System.MidpointRounding]::AwayFromZero)
            Write-Progress -Activity $progressActivityName `
                -Status "Progress: $($progressCount)/$($keywords.Count)" `
                -PercentComplete $progressPercent

            # 1. Activate Microsoft Edge.
            $null = $wshell.AppActivate('Microsoft Edge')
            Start-Sleep -Milliseconds 600
            # 2. Focus on the search bar(Ctrl+L).
            [System.Windows.Forms.SendKeys]::SendWait('^l')
            Start-Sleep -Milliseconds 500
            # 3. Paste keyword and execute the search.
            Set-Clipboard -Value $keyword
            Start-Sleep -Milliseconds 300
            [System.Windows.Forms.SendKeys]::SendWait('^v')
            Start-Sleep -Milliseconds 500
            [System.Windows.Forms.SendKeys]::SendWait('{ENTER}')
            # 4. Wait for a random interval.
            Start-Sleep -Seconds (Get-Random -Minimum 3 -Maximum 5)
            # Humane fake: Randomly simulate Page Down scrolling (0 to 2 times).
            [int]$pageDownCount = Get-Random -Minimum 0 -Maximum 3
            for ([int]$i = 0; $i -lt $pageDownCount; $i += 1) {
                [System.Windows.Forms.SendKeys]::SendWait('{PGDN}')
                Start-Sleep -Milliseconds (Get-Random -Minimum 400 -Maximum 900)
            }
            # 5. Wait for a random interval.
            Start-Sleep -Seconds (Get-Random -Minimum 3 -Maximum 6)
        }
    }
    finally {
        if ($null -ne $wshell) {
            $null = [System.Runtime.InteropServices.Marshal]::ReleaseComObject($wshell)
        }
        Write-Progress -Activity $progressActivityName -Completed
    }
}
#EndRegion '.\Public\Start-MicrosoftRewardsSearch.ps1' 124
#Region '.\Public\Test-CommandExists.ps1' -1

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
#EndRegion '.\Public\Test-CommandExists.ps1' 33
#Region '.\Public\Test-GitClean.ps1' -1

<#
.SYNOPSIS
Tests whether Git working tree and staging area are clean.
#>
function Test-GitClean {
    [OutputType([System.Boolean])]
    param ()

    if (-not (Test-CommandExists -Command 'git')) {
        'The command "git" does not exist.'
    }

    [string]$changesWithoutBranch = (git status --porcelain |
        Where-Object { $_ -cnotmatch '^##' }) -join "`n"

    [string]::IsNullOrWhiteSpace($changesWithoutBranch)
}
#EndRegion '.\Public\Test-GitClean.ps1' 18
#Region '.\Public\Test-StrictPath.ps1' -1

<#
.SYNOPSIS
Tests whether the specified path is valid, with stricter rules than Test-Path.

.PARAMETER LiteralPath
Specifies the path to test.

.PARAMETER PathType
Specifies the type of item the path should represent. Acceptable values are:

- 'Any'      : Any item (default)
- 'Container': A directory
- 'Leaf'     : A file

.NOTES
This function was created to handle some edge cases of Test-Path:
- In Windows PowerShell and PowerShell Core, Test-Path returns $true for a valid path with trailing whitespace (e.g., '/path/to/file ') instead of $false.
#>
function Test-StrictPath {
    [OutputType([System.Boolean])]
    param (
        [Parameter(ValueFromPipeline)]
        [AllowEmptyString()]
        [string]$LiteralPath,
        [ValidateSet('Any', 'Container', 'Leaf')]
        [string]$PathType = 'Any'
    )
    process {
        -not $LiteralPath.EndsWith(' ') -and (Test-Path -LiteralPath $LiteralPath -PathType $PathType)
    }
}
#EndRegion '.\Public\Test-StrictPath.ps1' 32
#Region '.\Public\Wait-ProcessSleepPrevention.ps1' -1

<#
.SYNOPSIS
Prevents the computer from sleeping while a specified process is running.
.PARAMETER ProcessName
Specifies the name of process to monitor (without file extension).
#>
function Wait-ProcessSleepPrevention {
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrWhiteSpace()]
        [string]$ProcessName
    )

    [bool]$isProcessRunning = [bool](Get-Process -Name $ProcessName)

    Enable-SleepPrevention
    while ($isProcessRunning) {
        Start-Sleep -Seconds 60
        $isProcessRunning = [bool](Get-Process -Name $ProcessName -ErrorAction 'SilentlyContinue')
    }
    Disable-SleepPrevention
}
#EndRegion '.\Public\Wait-ProcessSleepPrevention.ps1' 24

