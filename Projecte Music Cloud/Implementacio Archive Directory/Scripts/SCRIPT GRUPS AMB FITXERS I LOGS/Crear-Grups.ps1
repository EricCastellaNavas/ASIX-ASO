# Definim la ruta del fitxer de logs
$log = "$PSScriptRoot\grups.log"

# Intentem llegir el fitxer CSV
try {
    $dades = Import-Csv -Path $csv -Delimiter ";" -ErrorAction Stop
}

# Intentem llegir el fitxer CSV
try {
    $dades = Import-Csv -Path $csv -Delimiter ";" -ErrorAction Stop
}
catch {
    $missatge = "ERROR: No s'ha pogut llegir el CSV - $($_.Exception.Message)"

    Write-Host $missatge
    Add-Content -Path $log -Value $missatge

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

            $missatge = "AVIS: El grup $nomGrup ja existeix"

            Write-Host $missatge
            Add-Content -Path $log -Value $missatge

            continue
        }

        # Comprovem si la ruta existeix
        $rutaExisteix = Get-ADObject -Filter {DistinguishedName -eq $ruta} -ErrorAction Stop

        if (-not $rutaExisteix) {

            $missatge = "ERROR: La ruta $ruta no existeix"

            Write-Host $missatge
            Add-Content -Path $log -Value $missatge

            continue
        }

        # Creem el grup
        New-ADGroup -Name $nomGrup -SamAccountName $nomGrup -Path $ruta -GroupScope $ambit -GroupCategory $categoria -PassThru -ErrorAction Stop |
            Tee-Object -FilePath $log -Append
    }
    catch {

        # Registrem l'error
        $missatge = "ERROR: $nomGrup - $($_.Exception.Message)"

        Write-Host $missatge
        Add-Content -Path $log -Value $missatge
    }
}