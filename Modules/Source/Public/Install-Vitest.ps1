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
