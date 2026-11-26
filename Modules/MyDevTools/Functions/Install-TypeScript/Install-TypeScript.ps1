<#
.SYNOPSIS
Adds TypeScript and its settings to the current directory.

.PARAMETER Environment
Exactly one environment must be selected:
- Node
- Vite
- ViteReact
#>
function Install-TypeScript {
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([System.Void])]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('Node', 'Vite', 'ViteReact')]
        [string]$Environment
    )

    if (-not (Test-CommandExists -Command 'pnpm')) {
        throw 'The command "pnpm" does not exist.'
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
    # https://github.com/microsoft/TypeScript/wiki/Node-Target-Mapping
    # https://github.com/tsconfig/bases/tree/main/bases
    # For Node.js 24.
    [hashtable]$nodeCompilerOptions = @{
        'module'           = 'nodenext'
        'moduleResolution' = 'nodenext'
        'types'            = @('node')
        'outDir'           = './dist'
        'lib'              = @('es2024')
        'target'           = 'es2024'
    }
    [hashtable]$viteCompilerOptions = @{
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
    [hashtable]$viteReactOverrideCompilerOptions = @{
        'tsBuildInfoFile' = './node_modules/.tmp/tsconfig.app.tsbuildinfo'
        'jsx'             = 'react-jsx'
    }
    [string[]]$devDependencies = @(
        'typescript'
    )

    switch ($Environment) {
        'Node' {
            foreach ($key in $nodeCompilerOptions.Keys) {
                $tsConfig['compilerOptions'][$key] = $nodeCompilerOptions[$key]
            }
            $devDependencies += '@types/node'
        }
        'Vite' {
            foreach ($key in $viteCompilerOptions.Keys) {
                $tsConfig['compilerOptions'][$key] = $viteCompilerOptions[$key]
            }
        }
        'ViteReact' {
            foreach ($key in $viteCompilerOptions.Keys) {
                $tsConfig['compilerOptions'][$key] = $viteCompilerOptions[$key]
            }
            foreach ($key in $viteReactOverrideCompilerOptions.Keys) {
                $tsConfig['compilerOptions'][$key] = $viteReactOverrideCompilerOptions[$key]
            }

            $tsConfigJsonName = 'tsconfig.app.json'
        }
    }
    if ($PSCmdlet.ShouldProcess($PWD.ProviderPath, 'Install TypeScript')) {
        pnpm add -D @devDependencies
        Export-Json -LiteralPath (Join-Path -Path $PWD.ProviderPath -ChildPath $tsConfigJsonName) -Hashtable $tsConfig -WhatIf $false
    }
}
