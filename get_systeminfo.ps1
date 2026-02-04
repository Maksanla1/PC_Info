#requires -Version 5.1

if (-not (Get-Command -Name Get-ComputerInfo -ErrorAction SilentlyContinue)) {
    Write-Error "Get-ComputerInfo cmdlet puudub."
    exit 1
}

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
    
    if ($choice -match '[1-3]') { $ci = Get-ComputerInfo }

    switch ($choice) {
        '1' {
            Write-Host "`nKÄSKLUS 1" -ForegroundColor Red
            $prefixes = @('Windows', 'Bios', 'Cs', 'Os', 'TimeZone')
            $keywords = @('Date', 'Time', 'Uptime')
            
            foreach ($pre in $prefixes) {
                $props = $ci.PSObject.Properties.Name | Where-Object { 
                    $_ -like "$pre*" -and ($_ -like "*Date*" -or $_ -like "*Time*" -or $_ -like "*Uptime*")
                } | Sort-Object
                
                foreach ($p in $props) {
                    $val = $ci.$p
                    # Kuvame andmed formaadis Omadus : Väärtus
                    Write-Host ("{0,-32} : {1}" -f $p, $val)
                }
            }
        }

        '2' {
            Write-Host "`nKÄSKLUS 2" -ForegroundColor Red
            $dtProps = $ci.PSObject.Properties | Where-Object { 
                $_.Value -is [DateTime] -and $_.Name -notlike "*BiosInstall*" 
            } | Select-Object -ExpandProperty Name | Sort-Object

            foreach ($p in $dtProps) {
                $val = $ci.$p
                Write-Host ("{0,-32} : {1}" -f $p, $val)
            }
        }

        '3' {
            Write-Host "`nKÄSKLUS 3" -ForegroundColor Red
            $val = $ci.OsUptime
            Write-Host ("`n{0,-10} : {1}" -f "OsUptime", $val)
        }

        { $_ -eq 'x' -or $_ -eq 'X' } { $exit = $true }
    }

    if (-not $exit) {
        Write-Host ""
        Read-Host "Vajuta Enter, et jätkata"
    }
}