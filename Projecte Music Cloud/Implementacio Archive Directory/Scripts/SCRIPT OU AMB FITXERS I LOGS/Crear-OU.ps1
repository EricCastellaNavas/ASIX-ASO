# Llegim el fitxer CSV
$dades = Import-Csv -Path "$PSScriptRoot\Proves\ous_incorrectes.csv" -Delimiter ";"

# Definim la ruta del fitxer de logs
$log = "$PSScriptRoot\ous.log"

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomOU = $fila.name
    $ruta = $fila.path
    
    try {
        # Intentem crear la OU
        New-ADOrganizationalUnit -Name $nomOU -Path $ruta -PassThru -ErrorAction Stop |
            Tee-Object -FilePath $log -Append
    }
    catch {
        # Registrem l'error
        $missatge = "ERROR: $nomOU - $($_.Exception.Message)"

        Write-Host $missatge
        Add-Content -Path $log -Value $missatge
    }
}