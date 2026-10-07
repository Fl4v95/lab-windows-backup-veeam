# Lab Infrastructures & Sauvegardes Avancées (Windows / Veeam / Linux)

![Status](https://img.shields.io/badge/Status-In_Progress-orange)
![Level](https://img.shields.io/badge/Level-Bac%2B3%20SysAdmin-blue)
![Platform](https://img.shields.io/badge/Hypervisor-VirtualBox-fork)

##  Présentation du Projet

Ce projet a pour objectif de concevoir, déployer et valider une infrastructure d'entreprise virtuelle complète axée sur la **sauvegarde, la haute disponibilité et le Plan de Reprise d'Activité (PRA)**. 

Le lab permet d'expérimenter concrètement les stratégies de protection de données clés (règle du 3-2-1, immuabilité, restauration granulaire d'Active Directory et Bare-Metal Recovery).

---

## 📐 Architecture du Lab

L'environnement est entièrement virtualisé sur **Oracle VM VirtualBox** au sein d'un réseau NAT dédié (`192.168.10.0/24`) sans serveur DHCP pour maîtriser l'adressage statique.

```
+-----------------------------------------------------------------------------------+
|                               LAB-BACKUP-NET (192.168.10.0/24)                    |
|                                                                                   |
|  +--------------------+   +--------------------+   +--------------------+         |
|  |     SRV-AD01       |   |     SRV-BK01       |   |      NAS-01        |         |
|  | Windows Server 2022|   | Windows Server 2022|   |     Debian 12      |         |
|  |     192.168.10.10  |   |     192.168.10.20  |   |    192.168.10.30   |         |
|  +---------+----------+   +---------+----------+   +---------+----------+         |
|            |                        |                        |                    |
|       [Active Directory]       [Veeam Backup]          [Stockage Samba/iSCSI]     |
|            |                        |                        |                    |
+------------+------------------------+------------------------+--------------------+
```

### Inventaire des Machines Virtuelles

| Nom de la VM | OS | vCPU | RAM | Disque(s) | Adresse IP | Rôle / Services |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- |
| **`SRV-AD01`** | Windows Server 2022 | 2 | 3 Go | 50 Go | `192.168.10.10` | Contrôleur de Domaine (`simplon.local`), DNS |
| **`SRV-BK01`** | Windows Server 2022 | 2 | 4 Go | 60 Go | `192.168.10.20` | Serveur de sauvegarde Veeam B&R (À venir) |
| **`NAS-01`** | Debian 12 | 1 | 2 Go | 20 Go (OS) / 100 Go (Data) | `192.168.10.30` | Target de stockage distant (Partage SMB/Samba) |
| **`CLI-WIN11`**| Windows 11 | 2 | 3 Go | 60 Go | `192.168.10.50` | Poste client joint au domaine (À venir) |

---

## 🎯 Objectifs de TP et Compétences Mises en Œuvre

- [x] **Étape 1 :** Déploiement de l'infrastructure de base (AD DS, Réseau et Target de stockage Linux Samba).
- [ ] **Étape 2 :** Sauvegarde native Active Directory (System State avec Windows Server Backup) et restauration autoritaire DSRM.
- [ ] **Étape 3 :** Déploiement de Veeam Backup & Replication Community Edition et sauvegarde par agent.
- [ ] **Étape 4 :** Restauration granulaire au niveau objet avec Veeam Explorer pour Active Directory.
- [ ] **Étape 5 :** Mise en place d'un dépôt immuable contre les Ransomwares (Linux Hardened Repository) et simulation de sinistre total (Bare-Metal Recovery).

---

## 📁 Documentation du Lab

- [Guide d'installation et de résolution des problèmes (Troubleshooting)](./INSTALLATION_GUIDE.md)