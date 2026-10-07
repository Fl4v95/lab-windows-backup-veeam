# ==============================================================================
# SCRIPT D'AUTOMATISATION - INSTALLATION ACTIVE DIRECTORY (simplon.local)
# ==============================================================================

# Step 1 : Installation du rôle AD DS (Active Directory Domain Services)
Write-Host "1. Installation des rôles et fonctionnalités Active Directory..." -ForegroundColor Green
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

# Step 2 : Saisie sécurisée et confirmation du mot de passe DSRM
# On utilise une boucle (do...until) qui recommence tant que les mots de passe ne correspondent pas.
do {
    # 1. Demande du mot de passe (les caractères sont masqués à l'écran)
    $DSRMPassword = Read-Host "Entrez le mot de passe DSRM" -AsSecureString
    
    # 2. Demande de confirmation
    $DSRMPasswordConfirm = Read-Host "Confirmez le mot de passe DSRM" -AsSecureString

    # 3. Conversion temporaire pour comparer les deux valeurs saisies
    $pass1 = (New-Object System.Net.NetworkCredential("", $DSRMPassword)).Password
    $pass2 = (New-Object System.Net.NetworkCredential("", $DSRMPasswordConfirm)).Password

    # 4. Vérification de la correspondance et absence de valeur vide
    if ($pass1 -ne $pass2) {         Write-Host "Erreur : Les mots de passe ne correspondent pas. Veuillez recommencer.`n" -ForegroundColor Red     } elseif ([string]::IsNullOrWhiteSpace($pass1)) {
        Write-Host "Erreur : Le mot de passe ne peut pas être vide. Veuillez recommencer.`n" -ForegroundColor Red
    }

} until ($pass1 -eq $pass2 -and -not [string]::IsNullOrWhiteSpace($pass1))

Write-Host "Mot de passe DSRM validé avec succès." -ForegroundColor Green

# Step 3 : Promotion du serveur en Contrôleur de Domaine
Write-Host "2. Création de la forêt Active Directory 'simplon.local'..." -ForegroundColor Green
Install-ADDSForest `
    -DomainName "simplon.local" `
    -DomainNetbiosName "SIMPLON" `
    -SafeModeAdministratorPassword $DSRMPassword `
    -InstallDns:$true `
    -Force:$true