# Versió 1 — Creació d'OU a partir d'un fitxer CSV

## Preparació dels fitxers

Primer he creat els tres fitxers necessaris:

- `Crear-OU.ps1`: primera versió del script, sense control d'errors.
- `ous_correctes.csv`: conté totes les OU del projecte MusicCloud amb les seves rutes correctes.
- `ous_incorrectes.csv`: conté OU duplicades i rutes incorrectes per provocar errors durant l'execució.

També utilitzaré el fitxer `ous.log` per guardar els resultats i els errors que es produeixin durant les proves.

## Procediment de les proves

Primer executaré el script amb el fitxer `ous_correctes.csv` per comprovar que es creen correctament totes les unitats organitzatives del projecte MusicCloud.

Una vegada comprovat que el script funciona sense errors, l'executaré amb el fitxer `ous_incorrectes.csv` per observar els errors que es produeixen.

Guardaré els resultats de les dues execucions al fitxer `ous.log`, sense sobreescriure els registres anteriors, per deixar constància de les proves realitzades.

A partir dels errors detectats, aniré creant noves versions del script per solucionar-los individualment.

Després de cada modificació, tornaré a fer les proves necessàries per comprovar que el script continua funcionant correctament i guardaré els nous resultats al fitxer `ous.log`.

### Primer error detectat: ruta incorrecta del fitxer CSV

En executar el script per primera vegada, PowerShell ha mostrat un error indicant que no podia trobar el fitxer `ous.csv`.

El problema era que el nom i la ruta del fitxer CSV no eren correctes.

Per solucionar-ho, he modificat la ruta del fitxer dins del script, indicant la carpeta `Proves` i el nom correcte del fitxer `ous_correctes.csv`.

Després d'aquesta modificació, tornaré a executar el script per comprovar que funciona correctament.

### Error detectat al fitxer CSV correcte

En comprovar els resultats de la primera execució, he observat que no s'havia creat cap OU i que el fitxer de logs estava buit.

En revisar el CSV, he detectat que les dues primeres files utilitzaven el domini musiccloud.local en lloc d'aso.local.

He corregit les dues rutes per adaptar-les al domini del nostre servidor.

### Prova amb el CSV correcte (Happy Path)

Després de corregir els errors detectats anteriorment, he tornat a executar el script amb el fitxer `ous_correctes.csv`.

He comprovat que s'han creat correctament les 19 unitats organitzatives del projecte MusicCloud i que els resultats s'han guardat al fitxer `ous.log`.

Per tant, dono per superada la prova amb les dades correctes.

He observat que el fitxer de logs mostra molta informació innecessària de cada OU. Més endavant milloraré el format dels logs perquè siguin més fàcils de llegir.

El següent pas serà executar el mateix script amb el fitxer `ous_incorrectes.csv` per detectar i analitzar els errors.

### Preparació de la prova amb dades incorrectes (Unhappy Path)

Una vegada comprovat que el script funciona correctament amb el fitxer `ous_correctes.csv`, modificaré la ruta del CSV dins del script perquè llegeixi el fitxer `ous_incorrectes.csv`.

L'objectiu d'aquesta prova és observar com es comporta el script quan intenta crear OU que ja existeixen o quan la ruta indicada no és correcta.

Comprovaré els errors que es produeixin i si aquests queden registrats al fitxer `ous.log`.

De moment, no afegiré cap control d'errors, ja que primer vull identificar-los i, posteriorment, solucionar-los individualment.

### Prova amb el CSV incorrecte (Unhappy Path)

He executat el script amb el fitxer `ous_incorrectes.csv` i he detectat dos tipus d'errors:

- Error 8305: el script intenta crear una OU que ja existeix. Aquest error s'ha produït amb les OU MusicCloud i Usuaris.
- Error ADIdentityNotFoundException: el script intenta crear una OU en una ruta que no existeix. Aquest error s'ha produït amb la OU Prova.

També he comprovat que el script continua executant-se després de cada error.

A continuació, comprovaré que els errors han quedat registrats al fitxer `ous.log` i començaré a modificar el script per solucionar-los individualment.

### Error detectat en el registre dels logs

Després d'executar el script amb el fitxer `ous_incorrectes.csv`, he comprovat que els errors apareixen a la terminal, però no es guarden al fitxer `ous.log`.

Per solucionar aquest problema, incorporaré un control d'errors mitjançant `try/catch` i utilitzaré la comanda `Add-Content` per guardar els missatges d'error al fitxer de logs.

Després tornaré a executar el script amb el CSV incorrecte per comprovar que els errors es registren correctament.

### Resultat de la incorporació del try/catch

Després de modificar el script, he tornat a executar-lo amb el fitxer `ous_incorrectes.csv`.

He comprovat que el `try/catch` captura correctament els errors, mostra un missatge més entenedor i permet continuar amb l'execució del script.

També he comprovat que els errors es registren correctament al fitxer `ous.log`.

El següent pas serà solucionar l'error que es produeix quan intentem crear una OU que ja existeix.

### Resultat de la versió 2

Després d'incorporar el `try/catch` al script, he tornat a executar la prova amb el CSV incorrecte.

He comprovat que els tres errors apareixen a la terminal i es registren correctament al fitxer `ous.log`, sense eliminar els registres anteriors.

Dono per solucionat el problema del registre dels errors.

El següent pas serà comprovar si les OU ja existeixen abans d'intentar crear-les, per evitar l'error 8305.

### Resultat de la versió 3

Després d'incorporar la comprovació de les OU duplicades, he tornat a executar el script amb el CSV incorrecte.

He comprovat que, quan una OU ja existeix, el script mostra un avís, el registra al fitxer `ous.log` i continua amb la següent fila sense intentar crear-la.

Encara es produeix un error quan la ruta indicada al CSV no existeix.

Per solucionar aquest problema, a la versió següent incorporaré una comprovació de la ruta abans de crear la OU.

### Resultat de la versió 4

Després d'incorporar la comprovació de les rutes, he tornat a executar el script amb el CSV incorrecte.

He comprovat que el script detecta si la ruta no existeix abans d'intentar crear la OU. En aquest cas, mostra un missatge d'error i el registra al fitxer `ous.log`.

També he comprovat que el control de les OU duplicades continua funcionant correctament i que es conserven els logs de les execucions anteriors.

El següent pas serà incorporar el control d'errors durant la lectura del fitxer CSV.

### Versió 5 — Control d'errors de lectura del CSV

He incorporat un segon bloc `try/catch` per controlar els errors que es poden produir durant la lectura del fitxer CSV.

Si el fitxer no existeix o no es pot llegir, el script mostrarà un missatge d'error, el guardarà al fitxer `ous.log` i finalitzarà l'execució.

Per comprovar que aquesta modificació funciona correctament, faré una prova indicant la ruta d'un fitxer CSV inexistent.

### Resultat de la versió 5

Per comprovar el control d'errors durant la lectura del CSV, he modificat temporalment la ruta del fitxer i he indicat un fitxer inexistent anomenat `no_existeix.csv`.

En executar el script, he comprovat que detecta correctament l'error, mostra un missatge a la terminal, el registra al fitxer `ous.log` i finalitza l'execució.

Dono per solucionat el problema de la lectura de fitxers CSV inexistents.

A continuació, recuperaré la ruta del CSV incorrecte per comprovar que les funcionalitats de les versions anteriors continuen funcionant correctament.

### Comprovació de les funcionalitats anteriors

Després de comprovar el control d'errors de lectura del CSV, he recuperat la ruta del fitxer `ous_incorrectes.csv` i he tornat a executar el script.

He comprovat que el control de les OU duplicades i de les rutes inexistents continua funcionant correctament. També he verificat que es conserven els registres anteriors al fitxer `ous.log`.

El següent pas serà millorar el format dels logs per facilitar-ne la lectura.

### Versió 6 — Millora del format dels logs

He observat que el fitxer de logs mostra informació innecessària quan es crea una OU i que els missatges no indiquen la data ni l'hora.

Per solucionar-ho, crearé una funció que s'encarregarà de mostrar els missatges a la terminal i registrar-los al fitxer `ous.log` amb la data i l'hora corresponents.

D'aquesta manera, també evitaré repetir les comandes `Write-Host` i `Add-Content` en diferents parts del script.

Després de fer aquesta modificació, tornaré a comprovar el funcionament del script.

### Resultat de la versió 6

Després d'incorporar la funció `Escriure-Log`, he tornat a executar el script amb el CSV incorrecte.

He comprovat que els avisos i els errors es mostren correctament a la terminal i es registren al fitxer `ous.log` amb la data i l'hora corresponents.

També he verificat que es conserven els registres de les versions anteriors.

Dono per superada la prova amb les dades incorrectes. A continuació, faré les proves finals per comprovar que totes les funcionalitats del script continuen funcionant correctament.

### Prova de creació d'una OU amb la versió 6

Com que totes les OU del projecte MusicCloud ja existien, he creat un nou fitxer anomenat `ous_prova_creacio.csv` per comprovar que les modificacions del script no han afectat la creació de les OU.

He executat el script i he comprovat que la OU `Prova_Creacio` s'ha creat correctament i que el resultat s'ha registrat al fitxer `ous.log` amb la data i l'hora.

Dono per superada la prova de creació d'una nova OU.

### Error detectat durant les proves finals

En comprovar el funcionament del script amb un fitxer CSV inexistent, he observat que l'error es registra correctament al fitxer `ous.log`, però no incorpora la data ni l'hora.

Revisaré el primer bloc `try/catch` per assegurar-me que també utilitza la funció `Escriure-Log`, igual que la resta del script.

### Correcció del registre d'errors de lectura del CSV

He modificat el primer bloc `catch` perquè utilitzi la funció `Escriure-Log`.

Després de tornar a executar el script amb un CSV inexistent, he comprovat que l'error es registra correctament amb la data i l'hora.

Dono per superada aquesta prova. Només queda fer la comprovació final amb el CSV correcte del projecte MusicCloud.

### Error detectat durant la prova final

En executar el script amb el CSV correcte, he observat que alguns avisos apareixien a la terminal, però no es registraven al fitxer `ous.log`.

Després de repetir la prova, he detectat que la comanda `Add-Content` generava un error perquè el fitxer de logs estava sent utilitzat per un altre procés.

Per solucionar aquest problema, modificaré la funció `Escriure-Log` perquè, si no pot escriure al fitxer, esperi un segon i ho torni a intentar fins a un màxim de cinc intents.

### Resultat de la versió 7

Després de modificar la funció `Escriure-Log` per incorporar un màxim de cinc intents d'escriptura, he tornat a executar el script amb el fitxer `ous_correctes.csv`.

He comprovat que el script processa correctament les 19 OU del projecte MusicCloud i que tots els avisos es registren al fitxer `ous.log` amb la data i l'hora.

Durant aquesta execució no s'ha produït cap error d'escriptura al fitxer de logs.

Dono per superada la prova amb el CSV correcte. A continuació, tornaré a comprovar les funcionalitats anteriors per assegurar-me que aquesta última modificació no les ha afectat.

### Comprovació del CSV incorrecte amb la versió 7

Després de solucionar els problemes d'escriptura al fitxer de logs, he tornat a executar el script amb el fitxer `ous_incorrectes.csv`.

He comprovat que el control de les OU duplicades i de les rutes inexistents continua funcionant correctament.

Els tres missatges s'han registrat al fitxer `ous.log` amb la data i l'hora, sense errors d'escriptura.

Dono per superada la prova amb el CSV incorrecte.

### Prova final de creació d'una OU amb la versió 7

He modificat el fitxer `ous_prova_creacio.csv` per crear una nova OU anomenada `Prova_Creacio_V7`.

He comprovat que la OU s'ha creat correctament i que el resultat s'ha registrat al fitxer `ous.log` amb la data i l'hora.

Amb aquesta prova, he verificat que les modificacions introduïdes durant el desenvolupament del script no han afectat la seva funcionalitat principal.

## Conclusió final

He desenvolupat el script progressivament, creant diferents versions i solucionant els errors detectats durant les proves.

El script final permet crear unitats organitzatives a partir d'un fitxer CSV, comprovar si ja existeixen, detectar rutes inexistents i gestionar errors de lectura del fitxer.

També incorpora un sistema de registre de logs amb data i hora i un mecanisme de reintents en cas que el fitxer de logs estigui temporalment bloquejat.

Després de realitzar les proves amb dades correctes i incorrectes, he comprovat que totes les funcionalitats previstes funcionen correctament.

Com a limitació, no he comprovat el comportament del script quan el fitxer de logs continua bloquejat durant els cinc intents d'escriptura.

## Canvi del nom del domini

Inicialment havia configurat el domini amb el nom `aso.local`, però el nom correcte del projecte era `musiccloud.local`.

He realitzat el canvi de domini mitjançant l'eina `rendom`, mantenint totes les unitats organitzatives creades anteriorment.

També he actualitzat el nom DNS del controlador de domini, les GPO, els registres DNS i les rutes dels fitxers CSV.

Finalment, he comprovat el funcionament d'Active Directory, del DNS i del script de creació d'OU. Totes les proves realitzades han estat satisfactòries i s'han conservat les 19 OU del projecte sense necessitat de modificar el codi del script V7.