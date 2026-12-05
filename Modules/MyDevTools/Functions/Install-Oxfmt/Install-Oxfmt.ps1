<#
.SYNOPSIS
Adds Oxfmt to the current directory.

.PARAMETER UseTailwindCss
Specifies whether to enable automatic class sorting for Tailwind CSS.
#>
function Install-Oxfmt {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [switch]$UseTailwindCss
    )

    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
    }

    [string]$templateOxfmtrcName = $UseTailwindCss ? '.oxfmtrc-tailwindcss.json' : '.oxfmtrc.json'
    [string]$oxfmtrcFullName = Join-Path -Path $PWD.ProviderPath -ChildPath '.oxfmtrc.json'
    [string[]]$devDependencies = @(
        'oxfmt'
    )

    Add-NpmScript -NameToScript @{
        'format' = 'oxfmt'
    }
    if ($PSCmdlet.ShouldProcess($oxfmtrcFullName, 'Create .oxfmtrc.json')) {
        Join-Path -Path $PSScriptRoot -ChildPath 'templates', $templateOxfmtrcName |
        Copy-Item -Destination $oxfmtrcFullName -Force
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install oxfmt package using pnpm')) {
        &'pnpm' 'add' '-D' @devDependencies
    }
}
