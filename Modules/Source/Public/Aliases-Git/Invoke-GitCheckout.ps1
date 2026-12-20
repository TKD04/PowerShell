function Invoke-GitCheckout {
    &'git' 'checkout' @args
}
New-Alias -Name 'che' -Value 'Invoke-GitCheckout'
