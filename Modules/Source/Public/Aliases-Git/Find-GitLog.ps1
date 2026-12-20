function Find-GitLog {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an%]Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' "--grep=$($args)"
}

New-Alias -Name 'lgrep' -Value 'Find-GitLog'
