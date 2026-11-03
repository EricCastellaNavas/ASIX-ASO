function FunctionName {
  #sentencies de la funcio
}
param (#els parametres sempre van tambe fora de la funcio
    [Parameter(Mandatory=$true)]#obliguem a posar un parametre
    [string]$text, #serveix per definir el tipus de parametre que volem    
    [Parameter(Mandatory=$true)]
    [string]$text2
     )
$nom="Miquel"
function write-message {
    param (
    [Parameter(Mandatory=$true)]#obliguem a posar un parametre
    [string]$text, #serveix per definir el tipus de parametre que volem

    [Parameter(Mandatory=$true)]
    [string]$text2
    )
    Write-Host "Abans de declarar la variable $nom"
    $nom="Maria"#les variables dins de la funcio tenen un abast local, nomes es poden utilitzar dins de la funcio
    write-host "$text---$text2 $nom" #primer agafa la variable de la funcio i si no la troba agafa la variable global
    return $nom #ens serveix per retornar un valor de la funcio, si no es retorna res, el valor que retorna es null, 
    #tot el que forma part de la funcio es retorna, per tant si no es retorna res, el valor que retorna es null

}

#utilitzarem param per defnir els parametres de la funcio
#posar les funcions en ordre
####################################################################MAIN

#tot el que pugui fallar dins de un trycatch, si falla el try, es passa al catch
#try { #no posar mai la funcio dins del try, ja que si falla la funcio, no es passa al catch, ja que el try no ha fallat
    # Codi que volem executar
#}
#catch {
    # Codi que s'executa si hi ha un error
#}
#finally {
    # Codi que s'executa sempre (opcional)
#}

$nom= Write-message -text $text -text2 "diferent" #el valor que retorna la funcio es guarda a la variable $nom