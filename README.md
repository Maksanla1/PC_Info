# Süsteemi info PowerShelli skript

Selles repositooriumis on PowerShelli skript, mis kuvab Windowsi arvuti kohta erinevat süsteemi‑ ja operatsioonisüsteemi infot ning töötab nii Windows PowerShell 5.1 kui ka PowerShell 7 all.[web:5]

## Eesmärk

Skripti eesmärk on anda kiire ülevaade arvuti olulisemast infost:

- millal on Windows ja BIOS paigaldatud või uuendatud  
- mis ajavöönd ja kohalik kellaaeg on masinas  
- millal arvuti viimati taaskäivitati ja kui kaua on ta järjest töötanud  

Kasutaja saab interaktiivsest menüüst valida kolme info­variandi vahel (“Käsklus 1–3”).

## Nõuded

- Operatsioonisüsteem: Windows 10 / 11 (või muu Windows, kus `Get-ComputerInfo` on olemas).[web:5]  
- PowerShelli versioon:
  - Windows PowerShell 5.1 **või**
  - PowerShell 7 (x64, Windowsis).  
- Skriptifail peab olema salvestatud kodeeringuga **UTF‑8 with BOM** või **UTF‑16 LE (Unicode)**, et eesti täpitähed töötaksid ka PowerShell 5.1 konsoolis.[web:39][web:63]

## Paigaldamine

1. Lae alla fail `Get-SystemInfoMenu.ps1`.  
2. Salvesta fail tekstiredaktoris (nt VS Code) kodeeringuga **UTF‑8 with BOM**:
   - VS Code’is: klõpsa paremas allnurgas encodingu tekstil → **Save with Encoding…** → vali `UTF-8 with BOM` (`utf8bom`).[web:63][web:77]  
3. Kopeeri see fail teistesse arvutitesse täpselt samal kujul (faili encoding jääb alles).

## Kasutamine

1. Ava PowerShell:

   - Windows PowerShell 5.1 või  
   - PowerShell 7 (x64).

2. Liigu kausta, kus skript asub:

   ```powershell
   cd C:\Scripts
