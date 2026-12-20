function Get-GitLog {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an]%Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' @args
}

New-Alias -Name 'l' -Value 'Get-GitLog'
