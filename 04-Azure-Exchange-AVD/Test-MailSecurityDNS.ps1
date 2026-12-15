<#
.SYNOPSIS
    Prueft die wichtigsten E-Mail-Sicherheits-DNS-Eintraege (MX, SPF, DMARC) einer Domain.
.DESCRIPTION
    Liest ueber Resolve-DnsName den MX-Record, den TXT-Eintrag fuer SPF (v=spf1)
    sowie den _dmarc TXT-Eintrag einer angegebenen Domain aus, um Mailflow- und Phishing-Schutz zu verifizieren.
.AUTHOR
    Nermin Kamber
#>

param(
    [Parameter(Mandatory = $false)]
    [string]$Domain = "microsoft.com"
)

Write-Host "====================================================" -ForegroundColor Cyan
Write-Host " MAILFLOW & DNS SECURITY CHECK: $Domain" -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan

# 1. MX-Record pruefen (Mailserver)
Write-Host "`n[1] MX-Records (Mail Exchanger):" -ForegroundColor Yellow
$MX = Resolve-DnsName -Name $Domain -Type MX -ErrorAction SilentlyContinue
if ($MX) {
    $MX | Select-Object Name, NameExchange, Preference | Format-Table -AutoSize
} else {
    Write-Warning "Kein MX-Record gefunden."
}

# 2. SPF-Record pruefen (Sender Policy Framework)
Write-Host "[2] SPF-Record (v=spf1):" -ForegroundColor Yellow
$SPF = Resolve-DnsName -Name $Domain -Type TXT -ErrorAction SilentlyContinue | Where-Object { $_.Strings -match "v=spf1" }
if ($SPF) {
    $SPF | Select-Object Name, Strings | Format-Table -Wrap
} else {
    Write-Warning "Kein gueltiger SPF-Record gefunden!"
}

# 3. DMARC-Record pruefen
Write-Host "[3] DMARC-Record (_dmarc.$Domain):" -ForegroundColor Yellow
$DMARC = Resolve-DnsName -Name "_dmarc.$Domain" -Type TXT -ErrorAction SilentlyContinue | Where-Object { $_.Strings -match "v=DMARC1" }
if ($DMARC) {
    $DMARC | Select-Object Name, Strings | Format-Table -Wrap
} else {
    Write-Warning "Kein DMARC-Record unter _dmarc.$Domain gefunden!"
}
