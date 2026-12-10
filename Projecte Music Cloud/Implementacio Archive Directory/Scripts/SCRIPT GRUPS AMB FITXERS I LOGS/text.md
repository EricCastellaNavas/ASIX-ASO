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

