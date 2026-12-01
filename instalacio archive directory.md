# Ara instalarem el archivwe dirctory al servidor windows per poder fer correctament l'execucio dels scripts
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools


# Crear el domini ASO

Install-ADDSForest -DomainName "aso.local" -DomainNetbiosName "ASO" -InstallDNS

demnana la configuracio de la contrasenay que sera Patata123