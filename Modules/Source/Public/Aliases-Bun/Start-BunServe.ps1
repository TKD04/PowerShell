function Start-BunServe {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bunx' 'serve@latest' @args
}

New-Alias -Name 'bnserve' -Value 'Start-BunServe'
