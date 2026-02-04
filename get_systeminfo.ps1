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
    $ci = Get-ComputerInfo

    switch ($choice) {
        '1' {
            Write-Host "`nKÄSKLUS 1" -ForegroundColor Red -BackgroundColor White
            $prefixes = @('Windows', 'Bios', 'Cs', 'Os', 'TimeZone')
            $keywords = @('Date', 'Time', 'Uptime')
            
            # Kogume andmed objekti, mida on kerge vormindada
            $output = [ordered]@{ }
            foreach ($pre in $prefixes) {
                $props = $ci.PSObject.Properties.Name | Where-Object { 
                    $_ -like "$pre*" -and ($_ -like "*Date*" -or $_ -like "*Time*" -or $_ -like "*Uptime*")
                } | Sort-Object
                
                foreach ($p in $props) {
                    $val = $ci.$p
                    if ($val -is [DateTime]) {
                        $output[$p] = $val.ToString("dd.MM.yyyy HH:mm:ss")
                    } else {
                        $output[$p] = $val
                    }
                }
            }
            [PSCustomObject]$output | Format-List
        }

        '2' {
            Write-Host "`nKÄSKLUS 2" -ForegroundColor Red -BackgroundColor White
            # Dünaamiline otsing: leiame ainult DateTime tüüpi väljad
            $output = [ordered]@{ }
            $dtProps = $ci.PSObject.Properties | Where-Object { 
                $_.Value -is [DateTime] -and $_.Name -notlike "*BiosInstall*" 
            } | Sort-Object Name

            foreach ($p in $dtProps) {
                $output[$p.Name] = ([datetime]$p.Value).ToString("dd.MM.yyyy HH:mm:ss")
            }
            [PSCustomObject]$output | Format-List
        }

        '3' {
            Write-Host "`nKÄSKLUS 3" -ForegroundColor Red -BackgroundColor White
            # Kasutame otsest väljakutset, et vältida tühja vastust
            $uptime = $ci.OsUptime
            Write-Host "`nOsUptime : $uptime"
        }

        { $_ -eq 'x' -or $_ -eq 'X' } { $exit = $true }
    }

    if (-not $exit) {
        Write-Host ""
        Read-Host "Vajuta Enter, et jätkata"
    }
}