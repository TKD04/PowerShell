function New-BunViteProject {
    if (-not (Test-CommandExists -Command 'bun')) {
        throw 'The command "bun" was not found.'
    }

    &'bun' 'create' 'vite'
}

New-Alias -Name 'bnvite' -Value 'New-BunViteProject'
