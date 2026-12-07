function New-BunViteProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'vite'
}

New-Alias -Name 'bnvite' -Value 'New-BunViteProject'

function New-BunNextJsProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'next-app@latest'
}

New-Alias -Name 'bnnext' -Value 'New-BunNextJsProject'

function Start-BunServe {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bunx' 'serve@latest' @args
}

New-Alias -Name 'bnserve' -Value 'Start-BunServe'
