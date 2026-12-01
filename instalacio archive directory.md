# Instal·lació i configuració d'Active Directory

## 1. Instal·lació d'Active Directory

Instal·lem Active Directory al servidor Windows per poder executar
correctament els scripts de PowerShell.

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
```

## 2. Configuració de les IP estàtiques del servidor

Configurem les adreces IP estàtiques dels dos adaptadors de xarxa.

### Xarxa NAT

Aquest adaptador permet al servidor tenir accés a Internet.

```powershell
netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses "127.0.0.1"
```

### Xarxa Host-only

Aquest adaptador permet la comunicació entre l'ordinador físic
i el servidor virtual, inclosa la connexió per SSH.

```powershell
netsh interface ipv4 set address name="Ethernet 2" source=static address=192.168.56.50 mask=255.255.255.0 gateway=none

Set-DnsClientServerAddress -InterfaceAlias "Ethernet 2" -ServerAddresses "127.0.0.1"
```

**Important:** cal executar aquestes comandes des de la consola
de VirtualBox, ja que el canvi d'IP pot interrompre la connexió SSH.
Cal comprovar també que les adreces IP estiguin lliures.

## 3. Creació del domini ASO

Creem un nou bosc d'Active Directory amb el domini `aso.local`
i instal·lem el servidor DNS.

```powershell
Install-ADDSForest -DomainName "aso.local" -DomainNetbiosName "ASO" -InstallDNS
```

Durant la instal·lació, ens demanarà configurar la contrasenya
del mode de restauració dels serveis de directori (DSRM).

Un cop finalitzada la instal·lació, el servidor es reiniciarà
automàticament.

## 4. Actualització dels registres DNS

Buidem la memòria cau DNS, registrem les adreces IP del servidor
i reiniciem el servei Netlogon.

```powershell
ipconfig /flushdns
ipconfig /registerdns
Restart-Service Netlogon
```

## 5. Comprovació del funcionament del servidor

### Comprovar la configuració de xarxa

```powershell
ipconfig /all
```

### Comprovar el domini

```powershell
Get-ADDomain
```

### Comprovar els serveis

```powershell
Get-Service NTDS,DNS,ADWS
```

Els tres serveis han d'estar en estat `Running`.

### Comprovar el DNS intern

```powershell
Resolve-DnsName aso.local
```

### Comprovar el DNS extern

```powershell
Resolve-DnsName github.com
```

### Comprovar les unitats organitzatives (OU)

```powershell
Get-ADOrganizationalUnit -Filter *
```

### Comprovar els usuaris

```powershell
Get-ADUser -Filter *
```

### Comprovar els grups

```powershell
Get-ADGroup -Filter *
```

### Comprovar l'estat del controlador de domini

```powershell
dcdiag /q
```

Aquesta comanda mostra els errors detectats durant el diagnòstic
del controlador de domini.

## 6. Configuració final del servidor

| Paràmetre | Valor |
|---|---|
| Nom del servidor | ASO-SRV01 |
| Sistema operatiu | Windows Server 2022 Core |
| Domini | aso.local |
| NetBIOS | ASO |
| IP NAT | 10.0.2.15 |
| IP Host-only | 192.168.56.50 |
| Màscara de subxarxa | 255.255.255.0 |
| Porta d'enllaç NAT | 10.0.2.2 |
| DNS local IPv4 | 127.0.0.1 |
| DNS local IPv6 | ::1 |
| DHCP IPv4 | Desactivat |
| Distinguished Name | DC=aso,DC=local |
| Port SSH | 22 |
| Active Directory | Operatiu |
| Servidor DNS | Operatiu |

## 7. Connexió SSH al servidor

Des de l'ordinador físic, ens connectem al servidor mitjançant
la seva adreça IP estàtica.

```powershell
ssh Administrador@192.168.56.50
```

## 8. Preparació de l'entorn per executar els scripts

Importem el mòdul d'Active Directory.

```powershell
Import-Module ActiveDirectory
```

Obtenim automàticament el Distinguished Name del domini.

```powershell
$domini = (Get-ADDomain).DistinguishedName
```

D'aquesta manera, podem executar els scripts en diferents dominis
sense haver de modificar manualment la variable.

## 9. Conclusions

Ja tenim Active Directory instal·lat i configurat al servidor
Windows Server 2022 Core.

L'entorn està preparat per executar els scripts de PowerShell:

- Creació d'unitats organitzatives (OU).
- Creació de grups.
- Creació d'usuaris.
- Habilitació d'usuaris.
- Deshabilitació d'usuaris.
- Lectura de fitxers.
- Generació de logs.
- Gestió d'errors.