#requires -Version 5.1

$exit = $false

while (-not $exit) {
    Clear-Host
    Write-Host "=== Süsteemi info menüü ===`n"
    Write-Host "1 - Täpne süsteemi ja OS info"
    Write-Host "2 - Paigaldus- ja käivitusajad"
    Write-Host "3 - Ainult süsteemi töötamise aeg"
    Write-Host "X - Lõpeta"
    Write-Host ""

    $choice = Read-Host "Sisesta oma valik (1-3) või X lõpetamiseks"

    switch ($choice) {
        '1' {
            Write-Host "`nKÄSKLUS 1" -ForegroundColor Red
            # Sinu täpne käsk terminalist
            Get-ComputerInfo -Property ((Get-ComputerInfo).psobject.Properties | Where-Object {$_.Name -match 'date|time'} | Select-Object -ExpandProperty Name)
        }

        '2' {
            Write-Host "`nKÄSKLUS 2" -ForegroundColor Red
            # Sinu täpne käsk terminalist
            Get-ComputerInfo -Property ((Get-ComputerInfo).psobject.Properties | Where-Object {$_.Value -is [datetime]} | Select-Object -ExpandProperty Name)
        }

        '3' {
            Write-Host "`nKÄSKLUS 3" -ForegroundColor Red
            # Sinu täpne käsk terminalist koos '| fl' lõpuga
            Get-ComputerInfo -Property ((Get-ComputerInfo).psobject.Properties | Where-Object {$_.Value -is [timespan]} | Select-Object -ExpandProperty Name) | Format-List
        }

        { $_ -eq 'x' -or $_ -eq 'X' } { 
            $exit = $true 
        }
    }

    if (-not $exit) {
        Write-Host ""
        Read-Host "Vajuta Enter, et jätkata"
    }
}