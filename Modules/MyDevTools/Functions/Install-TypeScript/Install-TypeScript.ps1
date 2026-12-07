<#
.SYNOPSIS
Adds TypeScript and its settings to the current directory.

.PARAMETER Environment
Exactly one environment must be selected:
- Node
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
        [ValidateSet('Node', 'Vite', 'ViteReact')]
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
            'sourceMap'                          = $true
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
        # https://github.com/microsoft/TypeScript/wiki/Node-Target-Mapping
        # https://github.com/tsconfig/bases/tree/main/bases
        # For Node.js 24.
        'Node'      = @{
            'module'           = 'nodenext'
            'moduleResolution' = 'nodenext'
            'types'            = @('node')
            'outDir'           = './dist'
            'lib'              = @('es2024')
            'target'           = 'es2024'
        }
        'Vite'      = @{
            'module'           = 'esnext'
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
            'noEmit'           = $true
        }
        'ViteReact' = @{
            'tsBuildInfoFile' = './node_modules/.tmp/tsconfig.app.tsbuildinfo'
            'jsx'             = 'react-jsx'
        }
    }
    [string[]]$devDependencies = @(
        'typescript'
    )

    if ($Environment -eq 'Node') {
        $devDependencies += '@types/node'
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
