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
