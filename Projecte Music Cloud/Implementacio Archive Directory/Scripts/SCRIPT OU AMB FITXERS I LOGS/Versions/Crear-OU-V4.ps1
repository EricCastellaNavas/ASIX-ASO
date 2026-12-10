# Llegim el fitxer CSV
$dades = Import-Csv -Path "$PSScriptRoot\Proves\ous_incorrectes.csv" -Delimiter ";"

# Definim la ruta del fitxer de logs
$log = "$PSScriptRoot\ous.log"

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomOU = $fila.name
    $ruta = $fila.path

    try {

        # Comprovem si la OU ja existeix
        $dn = "OU=$nomOU,$ruta"

        $existeix = Get-ADOrganizationalUnit -Filter {DistinguishedName -eq $dn} -ErrorAction Stop

        if ($existeix) {

            $missatge = "AVIS: La OU $nomOU ja existeix"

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

        # Creem la unitat organitzativa
        New-ADOrganizationalUnit -Name $nomOU -Path $ruta -PassThru -ErrorAction Stop |
            Tee-Object -FilePath $log -Append
    }
    catch {

        $missatge = "ERROR: $nomOU - $($_.Exception.Message)"

        Write-Host $missatge
        Add-Content -Path $log -Value $missatge
    }
}