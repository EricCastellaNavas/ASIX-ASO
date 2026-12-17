# Versió 1 — Creació de grups a partir d'un fitxer CSV

## Preparació dels fitxers

He creat una nova carpeta per desenvolupar el script de creació de grups d'Active Directory.

Seguint el disseny del projecte MusicCloud, he definit un total de 10 grups de seguretat globals, distribuïts entre les OU Departaments, Projectes i Funcions.

He preparat els fitxers següents:

- `Crear-Grups.ps1`: primera versió del script.
- `grups_correctes.csv`: conté els 10 grups del projecte amb les seves rutes corresponents.
- `grups_incorrectes.csv`: conté grups duplicats i una ruta inexistent per realitzar proves d'errors.
- `Versions`: carpeta on guardaré les diferents versions del script.

## Objectiu de la primera versió

L'objectiu és comprovar que el script pot llegir les dades del fitxer CSV i crear els grups a Active Directory.

Inicialment no incorporaré cap control d'errors. A partir de les proves realitzades, aniré millorant el script i solucionant els problemes detectats individualment.

### Prova amb el CSV correcte (Happy Path)

He executat la primera versió del script amb el fitxer `grups_correctes.csv`.

He comprovat que s'han creat correctament els 10 grups del projecte MusicCloud i que tots tenen l'àmbit Global i la categoria Security.

Durant l'execució no s'ha produït cap error.

Dono per superada la prova amb les dades correctes.

El següent pas serà executar el script amb el fitxer `grups_incorrectes.csv` per detectar i analitzar els errors que es produeixin.

### Prova amb el CSV incorrecte (Unhappy Path)

He executat el script amb el fitxer `grups_incorrectes.csv` i he detectat dos tipus d'errors:

- Error 1318: el script intenta crear un grup que ja existeix. Aquest error s'ha produït amb els grups GG_Direccio i GG_Administracio.
- Error ADIdentityNotFoundException: el script intenta crear un grup en una ruta que no existeix. Aquest error s'ha produït amb el grup GG_Prova.

També he comprovat que el script continua executant-se després de cada error.

Actualment, els errors es mostren a la terminal, però no es registren en cap fitxer de logs.

Per solucionar aquest problema, a la versió següent incorporaré un control d'errors mitjançant try/catch i un sistema de registre de logs.

### Versió 2 — Control d'errors i registre de logs

He incorporat un bloc `try/catch` al script per capturar els errors durant la creació dels grups.

També he incorporat les comandes `Tee-Object` i `Add-Content` per registrar els resultats al fitxer `grups.log`.

Després d'executar el script amb el CSV incorrecte, he comprovat que els tres errors es mostren correctament a la terminal i es registren al fitxer de logs.

El següent pas serà comprovar que el script també registra correctament la creació d'un grup nou.

### Resultat de la versió 2

Per comprovar que el script també registra les creacions correctes, he creat un fitxer anomenat `grups_prova.csv` amb un grup temporal anomenat `GG_Prova_Creacio`.

He executat el script i he comprovat que el grup s'ha creat correctament a Active Directory.

També he verificat que la informació del grup s'ha registrat al fitxer `grups.log` i que es conserven els errors de les execucions anteriors.

He observat que els logs mostren molta informació innecessària quan es crea un grup correctament. Més endavant milloraré el format dels missatges.

Dono per superada la versió 2.

El següent pas serà incorporar una comprovació per detectar si els grups ja existeixen abans d'intentar crear-los.

### Resultat de la versió 3

He incorporat una comprovació mitjançant `Get-ADGroup` per detectar si un grup ja existeix abans d'intentar crear-lo.

La comprovació es realitza mitjançant l'atribut `SamAccountName`.

Després d'executar el script amb el CSV incorrecte, he comprovat que els grups duplicats generen un avís en lloc d'un error.

També he verificat que els avisos i els errors es registren correctament al fitxer `grups.log`.

Dono per solucionat el problema dels grups duplicats.

El següent pas serà incorporar una comprovació de la ruta abans d'intentar crear el grup.

### Resultat de la versió 4

He incorporat una comprovació mitjançant `Get-ADObject` per verificar que la ruta existeix abans d'intentar crear el grup.

Després d'executar el script amb el CSV incorrecte, he comprovat que detecta correctament les rutes inexistents i registra un missatge d'error al fitxer `grups.log`.

També he verificat que la comprovació dels grups duplicats continua funcionant correctament i que es conserven els registres anteriors.

El següent pas serà incorporar un control d'errors durant la lectura del fitxer CSV.

### Resultat de la versió 5

He incorporat un bloc `try-catch` per controlar els errors durant la lectura del fitxer CSV.

Per comprovar el seu funcionament, he modificat temporalment la ruta del CSV perquè apuntés a un fitxer inexistent.

Després d'executar el script, he comprovat que detecta correctament l'error, el registra al fitxer `grups.log` i finalitza l'execució sense intentar crear cap grup.

També he verificat que les comprovacions dels grups duplicats i les rutes inexistents continuen funcionant correctament.

Dono per solucionat el problema de la lectura del CSV.

El següent pas serà crear una funció que centralitzi el registre dels logs i incorpori la data i l'hora a cada missatge.

### Resultat de la versió 6

He incorporat la funció `Escriure-Log` per centralitzar el registre dels missatges i evitar la repetició de codi.

També he incorporat la data i l'hora a cada registre i he simplificat els missatges de creació correcta dels grups.

He realitzat proves amb grups duplicats, rutes inexistents, la creació d'un grup nou i la lectura d'un fitxer CSV inexistent.

Després de realitzar les proves, he comprovat que tots els avisos, errors i missatges de creació correcta es registren al fitxer `grups.log` amb la data i l'hora corresponents.

El següent pas serà incorporar un sistema de reintents d'escriptura al fitxer de logs per evitar la pèrdua de registres en cas de bloqueig temporal del fitxer.

### Resultat de la versió 7

He incorporat un sistema de reintents d'escriptura a la funció `Escriure-Log` per evitar la pèrdua de registres en cas de bloqueig temporal del fitxer de logs.

El script intenta escriure un màxim de cinc vegades, esperant un segon entre cada intent fallit.

He realitzat proves amb els fitxers CSV correcte, incorrecte i inexistent, així com amb la creació d'un grup nou.

També he provocat un bloqueig del fitxer `grups.log` per comprovar el comportament del script davant d'un error d'escriptura.

He verificat que, si no es pot escriure al fitxer, el script mostra un avís. Després de desbloquejar-lo, he tornat a executar el script i he comprovat que els registres es guarden correctament.

El següent pas serà eliminar els grups temporals utilitzats durant les proves i comprovar l'estructura definitiva dels grups del projecte MusicCloud.

### Finalització del script de creació de grups

Un cop finalitzades les proves de les diferents versions del script, he eliminat els tres grups temporals utilitzats durant el desenvolupament.

Abans d'eliminar-los, he comprovat que no tenien membres ni pertanyien a altres grups.

Finalment, he verificat que Active Directory conté els 10 grups definitius del projecte MusicCloud.

El script incorpora un sistema de registre de logs, control d'errors, detecció de grups duplicats, comprovació de rutes i reintents d'escriptura al fitxer de logs.

Dono per finalitzat el desenvolupament del script de creació de grups.