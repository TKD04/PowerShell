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
