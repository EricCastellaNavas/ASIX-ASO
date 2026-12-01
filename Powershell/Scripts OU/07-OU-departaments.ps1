param (
    [Parameter(Mandatory=$true)]
    [string]$nomOU,

    [string]$ruta = "DC=musiccloud,DC=local"
)

function Crea-OU {
    param (
        [string]$nom,
        [string]$rutaPare
    )

    try {
        $OU = Get-ADOrganizationalUnit -Identity "OU=$nom,$rutaPare" -ErrorAction Stop
    }
    catch {
        $OU = $null
    }

    if (-not $OU) {
        New-ADOrganizationalUnit -Name $nom -Path $rutaPare -ErrorAction Stop
    }
    else {
        Write-Host "L'OU ja existeix: $nom"
    }
}

try {
    $pare = Get-ADObject -Identity $ruta -ErrorAction Stop
}
catch {
    Write-Host "No existeix la ruta o no es pot consultar: $ruta"
    exit
}

try {
    Crea-OU -nom $nomOU -rutaPare $ruta
}
catch {
    Write-Host "No s'ha pogut crear l'OU: $nomOU"
    exit
}

$rutaOU = "OU=$nomOU,$ruta"
$departaments = @("Direcció", "Administració", "Suport Tècnic", "Producció Musical", "Informàtica", "Externs")

foreach ($departament in $departaments) {
    Crea-OU -nom $departament -rutaPare $rutaOU
}
