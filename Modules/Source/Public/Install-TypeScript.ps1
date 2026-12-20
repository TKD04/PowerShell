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
