# Fill in office, city, country and usage location for the Chimera users.
Import-Module Microsoft.Graph.Users
Connect-MgGraph -TenantId "ChimeraCapitalPartners.onmicrosoft.com" -Scopes "User.ReadWrite.All" -UseDeviceCode
$people = Import-Csv -Path (Join-Path $PSScriptRoot "../config/chimera_office_fix.csv") -Encoding UTF8
foreach ($p in $people) {
    try {
        Update-MgUser -UserId $p.UserPrincipalName `
            -OfficeLocation $p.OfficeLocation `
            -City $p.City `
            -Country $p.Country `
            -UsageLocation $p.UsageLocation `
            -ErrorAction Stop
        Write-Host "Updated  $($p.UserPrincipalName) -> $($p.OfficeLocation)"
    }
    catch {
        Write-Warning "FAILED   $($p.UserPrincipalName): $($_.Exception.Message)"
    }
}
Get-MgUser -All -Property DisplayName,OfficeLocation,Country |
    Where-Object { $_.OfficeLocation } |
    Group-Object OfficeLocation | Select-Object Name, Count | Sort-Object Count -Descending
Disconnect-MgGraph
