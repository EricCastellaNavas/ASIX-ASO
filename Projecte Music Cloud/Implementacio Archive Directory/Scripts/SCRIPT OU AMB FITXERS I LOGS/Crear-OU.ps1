# Llegim el fitxer CSV
$dades = Import-Csv -Path "$PSScriptRoot\Proves\ous_incorrectes.csv" -Delimiter ";"

# Definim la ruta del fitxer de logs
$log = "$PSScriptRoot\ous.log"

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomOU = $fila.name
    $ruta = $fila.path

    # Creem la unitat organitzativa
     New-ADOrganizationalUnit -Name $nomOU -Path $ruta -PassThru *>&1 |
        Tee-Object -FilePath $log -Append
}