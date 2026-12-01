# Ara instalarem el archive directory al servidor windows per poder fer correctament l'execucio dels scripts
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools


# Crear el domini ASO

Install-ADDSForest -DomainName "aso.local" -DomainNetbiosName "ASO" -InstallDNS

demana la configuracio de la contrasenay que sera Patata123

# Configurarem les ip statiques del servidor.

Red Nat

netsh interface ipv4 set address name="Ethernet" source=static address=10.0.2.15 mask=255.255.255.0 gateway=10.0.2.2

Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses "127.0.0.1"

Red interna

netsh interface ipv4 set address name="Ethernet 2" source=static address=192.168.56.50 mask=255.255.255.0 gateway=none

Set-DnsClientServerAddress -InterfaceAlias "Ethernet 2" -ServerAddresses "127.0.0.1"

# Comprovar la configuració de xarxa
ipconfig /all

# Comprovar el domini
Get-ADDomain

# Comprovar els serveis
Get-Service NTDS,DNS,ADWS

# Comprovar el DNS intern
Resolve-DnsName aso.local

# Comprovar el DNS extern
Resolve-DnsName github.com

# Comprovar les OU
Get-ADOrganizationalUnit -Filter *

# Comprovar els usuaris
Get-ADUser -Filter *

# Comprovar els grups
Get-ADGroup -Filter *

# Comprovar l'estat del controlador de domini
dcdiag /q

7. Configuració final del servidor
## Configuració final del servidor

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
| DNS local | 127.0.0.1 |
| DHCP IPv4 | Desactivat |
| Distinguished Name | DC=aso,DC=local |
| Port SSH | 22 |
| Active Directory | Operatiu |
| Servidor DNS | Operatiu |

8. Preparar l'entorn per executar els scripts

Import-Module ActiveDirectory

$domini = (Get-ADDomain).DistinguishedName

# Ja tenim preparat el archive directory 
