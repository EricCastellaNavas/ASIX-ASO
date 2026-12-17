# Definim la ruta del fitxer de logs
$log = "$PSScriptRoot\grups.log"

# Definim la ruta del fitxer CSV
$csv = "$PSScriptRoot\Proves\grups_incorrectes.csv"

# Funcio per registrar els logs
function Escriure-Log {
    param ($missatge)

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $registre = "[$data] $missatge"

    Write-Host $registre

    for ($intent = 1; $intent -le 5; $intent++) {

        try {
            Add-Content -Path $log -Value $registre -ErrorAction Stop
            return
        }
        catch {
            if ($intent -eq 5) {
                Write-Warning "No s'ha pogut escriure al fitxer de logs"
            }
            else {
                Start-Sleep -Seconds 1
            }
        }
    }
}

# Intentem llegir el fitxer CSV
try {
    $dades = Import-Csv -Path $csv -Delimiter ";" -ErrorAction Stop
}
catch {
    Escriure-Log "ERROR: No s'ha pogut llegir el CSV - $($_.Exception.Message)"
    exit 1
}

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomGrup = $fila.name
    $ruta = $fila.path
    $ambit = $fila.scope
    $categoria = $fila.category

    try {

        # Comprovem si el grup ja existeix
        $existeix = Get-ADGroup -Filter {SamAccountName -eq $nomGrup} -ErrorAction Stop

        if ($existeix) {

            Escriure-Log "AVIS: El grup $nomGrup ja existeix"
            continue
        }

        # Comprovem si la ruta existeix
        $rutaExisteix = Get-ADObject -Filter {DistinguishedName -eq $ruta} -ErrorAction Stop

        if (-not $rutaExisteix) {

            Escriure-Log "ERROR: La ruta $ruta no existeix"
            continue
        }

        # Creem el grup
        New-ADGroup -Name $nomGrup -SamAccountName $nomGrup -Path $ruta -GroupScope $ambit -GroupCategory $categoria -ErrorAction Stop

        Escriure-Log "OK: El grup $nomGrup s'ha creat correctament"
    }
    catch {
        Escriure-Log "ERROR: $nomGrup - $($_.Exception.Message)"
    }
}