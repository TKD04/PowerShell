function Get-GitLog3 {
    [string]$format = '%C(yellow)%h%Creset %C(green)%cd%Creset %s %C(red)%d%Creset %C(cyan)[%an]%Creset'

    &'git' 'log' '--oneline' '--graph' "--format=$($format)" '--date=format:%Y-%m-%d %H:%M' '-3' @args
}

New-Alias -Name 'll' -Value 'Get-GitLog3'
