# 📊 Scripts SQL d'Insertion de Données

Ce dossier contient les scripts SQL pour insérer des données de test dans les bases de données du projet.

## 📁 Fichiers Disponibles

### 1. `insert-clients.sql`
Insère 10 clients de test dans la table `client` de la base `clientservicedb`.

**Données insérées:**
- 10 clients avec noms et âges variés

### 2. `insert-cars.sql`
Insère 18 voitures de test dans la table `car` de la base `carservicedb`.

**Données insérées:**
- 18 voitures réparties entre les 10 clients
- Différentes marques et modèles
- Matricules uniques

### 3. `insert-all-data.sql` ⭐ (Recommandé)
Script complet qui insère toutes les données dans le bon ordre.

## 🚀 Comment Utiliser les Scripts

### Méthode 1: Ligne de Commande MySQL

```bash
# Exécuter le script complet (recommandé)
mysql -u root -p < sql-scripts/insert-all-data.sql

# Ou exécuter les scripts séparément
mysql -u root -p < sql-scripts/insert-clients.sql
mysql -u root -p < sql-scripts/insert-cars.sql
```

### Méthode 2: MySQL Workbench

1. Ouvrir MySQL Workbench
2. Se connecter à votre serveur MySQL
3. Ouvrir le fichier SQL (`File > Open SQL Script`)
4. Sélectionner `insert-all-data.sql`
5. Cliquer sur l'icône ⚡ (Execute) ou appuyer sur `Ctrl+Shift+Enter`

### Méthode 3: Console MySQL Interactive

```bash
# Se connecter à MySQL
mysql -u root -p

# Exécuter le script
source C:/Users/SalahPc/Desktop/Architecture-Micro-services-avec-RestTemplate/sql-scripts/insert-all-data.sql
```

### Méthode 4: Copier-Coller

1. Ouvrir le fichier SQL dans un éditeur de texte
2. Copier tout le contenu
3. Se connecter à MySQL:
   ```bash
   mysql -u root -p
   ```
4. Coller et exécuter le contenu

## 📋 Données Insérées

### Clients (10 au total)

| ID | Nom | Âge |
|----|-----|-----|
| 1 | Ahmed Benali | 28 |
| 2 | Fatima Zahra | 35 |
| 3 | Mohammed Alami | 42 |
| 4 | Salma Idrissi | 31 |
| 5 | Youssef Tazi | 45 |
| 6 | Amina Benjelloun | 29 |
| 7 | Karim El Fassi | 38 |
| 8 | Nadia Chraibi | 33 |
| 9 | Omar Lahlou | 50 |
| 10 | Zineb Berrada | 27 |

### Voitures (18 au total)

| Client | Nombre de voitures | Exemples |
|--------|-------------------|----------|
| Ahmed Benali | 2 | Toyota Corolla, Honda Civic |
| Fatima Zahra | 1 | Mercedes Classe C |
| Mohammed Alami | 3 | BMW Serie 3, Audi A4, VW Golf |
| Salma Idrissi | 1 | Renault Clio |
| Youssef Tazi | 2 | Peugeot 308, Citroen C4 |
| Amina Benjelloun | 1 | Ford Focus |
| Karim El Fassi | 2 | Nissan Qashqai, Mazda CX-5 |
| Nadia Chraibi | 1 | Hyundai Tucson |
| Omar Lahlou | 1 | Kia Sportage |
| Zineb Berrada | 2 | Dacia Duster, Seat Ibiza |

## ✅ Vérification des Données

Après l'insertion, vérifiez que les données sont bien présentes:

```sql
-- Vérifier les clients
USE clientservicedb;
SELECT * FROM client;

-- Vérifier les voitures
USE carservicedb;
SELECT * FROM car;

-- Voir les voitures par client
SELECT client_id, COUNT(*) as nb_voitures 
FROM car 
GROUP BY client_id;
```

## 🔄 Réinitialiser les Données

Si vous voulez supprimer toutes les données et recommencer:

```sql
-- Supprimer toutes les voitures
USE carservicedb;
TRUNCATE TABLE car;

-- Supprimer tous les clients
USE clientservicedb;
TRUNCATE TABLE client;

-- Puis réexécuter le script d'insertion
```

## 🧪 Tester avec les APIs

Après l'insertion, testez vos microservices:

### API Client Service (Port 8081)

```bash
# Récupérer tous les clients
curl http://localhost:8888/SERVICE-CLIENT/api/client

# Récupérer un client spécifique
curl http://localhost:8888/SERVICE-CLIENT/api/client/1
```

### API Car Service (Port 8082)

```bash
# Récupérer toutes les voitures (avec infos clients)
curl http://localhost:8888/SERVICE-CAR/api/car

# Récupérer une voiture spécifique
curl http://localhost:8888/SERVICE-CAR/api/car/1
```

## 📝 Notes Importantes

1. **Ordre d'exécution**: Toujours insérer les clients AVANT les voitures (car les voitures référencent les clients via `client_id`)

2. **IDs auto-incrémentés**: Les IDs sont générés automatiquement. Si vous avez déjà des données, les nouveaux IDs commenceront après le dernier ID existant.

3. **Données de test**: Ces données sont pour le développement/test uniquement. Ne pas utiliser en production.

4. **Modification**: Vous pouvez modifier les scripts pour ajouter vos propres données de test.

## 🛠️ Personnalisation

Pour ajouter vos propres données, suivez ce format:

```sql
-- Pour les clients
INSERT INTO client (nom, age) VALUES
('Votre Nom', 30.0);

-- Pour les voitures (utilisez l'ID du client)
INSERT INTO car (brand, model, matricule, client_id) VALUES
('Marque', 'Modèle', 'XX-12345-YY', ID_DU_CLIENT);
```

## ⚠️ Dépannage

**Erreur: "Table doesn't exist"**
- Solution: Démarrez d'abord les services Spring Boot pour créer les tables automatiquement

**Erreur: "Duplicate entry"**
- Solution: Les données existent déjà. Utilisez `TRUNCATE TABLE` pour réinitialiser

**Erreur: "Access denied"**
- Solution: Vérifiez vos identifiants MySQL (username/password)
