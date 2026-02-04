#requires -Version 5.1

# Kontrollime, et Get-ComputerInfo oleks olemas
if (-not (Get-Command -Name Get-ComputerInfo -ErrorAction SilentlyContinue)) {
    Write-Error "Get-ComputerInfo cmdlet puudub. Vaja on Windows PowerShell 5.1 või uuemat PowerShelli Windowsis."
    exit 1
}

$exit = $false

while (-not $exit) {
    Clear-Host
    Write-Host "=== Süsteemi info menüü ===`n"
    Write-Host "{1} - Täpne süsteemi ja OS info"
    Write-Host "{2} - Paigaldus- ja käivitusajad"
    Write-Host "{3} - Ainult süsteemi töötamise aeg"
    Write-Host "{X} - Lõpeta"
    Write-Host ""

    $choice = Read-Host "Sisesta oma valik (1-3) või X lõpetamiseks"

    switch ($choice) {
        '1' {
            $ci = Get-ComputerInfo
            $ci |
                Select-Object `
                    WindowsInstallDateFromRegistry,
                    BiosInstallDate,
                    BiosReleaseDate,
                    CsCurrentTimeZone,
                    CsEnableDaylightSavingsTime,
                    CsInstallDate,
                    OsCurrentTimeZone,
                    OsLocalDateTime,
                    OsLastBootUpTime,
                    OsUptime,
                    OsInstallDate,
                    TimeZone

            Write-Host ""
            Read-Host "Vajuta Enter, et jätkata"
        }
        '2' {
            $ci = Get-ComputerInfo
            $ci |
                Select-Object `
                    WindowsInstallDateFromRegistry,
                    BiosReleaseDate,
                    OsLocalDateTime,
                    OsLastBootUpTime,
                    OsInstallDate

            Write-Host ""
            Read-Host "Vajuta Enter, et jätkata"
        }
        '3' {
            $ci = Get-ComputerInfo
            $ci |
                Select-Object OsUptime

            Write-Host ""
            Read-Host "Vajuta Enter, et jätkata"
        }
        'x' { $exit = $true }
        'X' { $exit = $true }
        Default {
            Write-Host "Tundmatu valik. Vali 1, 2, 3 või X."
            Write-Host ""
            Read-Host "Vajuta Enter, et jätkata"
        }
    }
}
