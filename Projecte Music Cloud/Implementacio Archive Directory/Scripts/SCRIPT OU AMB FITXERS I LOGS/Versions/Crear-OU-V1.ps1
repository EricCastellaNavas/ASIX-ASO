# Llegim el fitxer CSV
$dades = Import-Csv -Path "$PSScriptRoot\ous.csv" -Delimiter ";"

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomOU = $fila.name
    $ruta = $fila.path

    # Creem la unitat organitzativa
    New-ADOrganizationalUnit -Name $nomOU -Path $ruta
}