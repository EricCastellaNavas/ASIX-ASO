# Llegim el fitxer CSV
$dades = Import-Csv -Path "$PSScriptRoot\Proves\grups_incorrectes.csv" -Delimiter ";"

# Recorrem totes les files del CSV
foreach ($fila in $dades) {

    $nomGrup = $fila.name
    $ruta = $fila.path
    $ambit = $fila.scope
    $categoria = $fila.category

    # Creem el grup
    New-ADGroup -Name $nomGrup -SamAccountName $nomGrup -Path $ruta -GroupScope $ambit -GroupCategory $categoria
}