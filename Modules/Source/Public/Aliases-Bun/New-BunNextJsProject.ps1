function New-BunNextJsProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'next-app@latest'
}

New-Alias -Name 'bnnext' -Value 'New-BunNextJsProject'
