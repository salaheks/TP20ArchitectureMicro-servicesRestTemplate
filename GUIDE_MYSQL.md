# Guide de Configuration MySQL pour le Projet Microservices

Ce guide vous explique comment créer et configurer les bases de données MySQL pour ce projet d'architecture microservices.

## 📋 Prérequis

- MySQL Server installé sur votre machine
- Accès root à MySQL
- Les services Spring Boot configurés (déjà fait ✓)

## 🗄️ Bases de Données Requises

Ce projet nécessite **2 bases de données** :

1. **clientservicedb** - pour le service Client (port 8081)
2. **carservicedb** - pour le service Car (port 8082)

## 🚀 Méthode 1 : Création Automatique (Recommandée)

Les bases de données sont configurées pour se créer automatiquement grâce au paramètre `createDatabaseIfNotExist=true` dans les fichiers `application.yml`.

### Étapes :

1. **Démarrer MySQL Server**
   ```bash
   # Vérifier que MySQL est en cours d'exécution
   # Windows : Ouvrir Services et démarrer "MySQL80" (ou votre version)
   ```

2. **Vérifier les identifiants MySQL**
   - Username : `root`
   - Password : `` (vide par défaut)
   - Port : `3306`

3. **Démarrer les services Spring Boot**
   
   Les services vont automatiquement créer les bases de données au démarrage !

## 🔧 Méthode 2 : Création Manuelle

Si vous préférez créer les bases de données manuellement :

### Étape 1 : Se connecter à MySQL

```bash
mysql -u root -p
```

### Étape 2 : Créer les bases de données

```sql
-- Créer la base de données pour le service Client
CREATE DATABASE IF NOT EXISTS clientservicedb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Créer la base de données pour le service Car
CREATE DATABASE IF NOT EXISTS carservicedb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Vérifier que les bases de données sont créées
SHOW DATABASES;
```

### Étape 3 : (Optionnel) Créer un utilisateur dédié

```sql
-- Créer un utilisateur pour les microservices
CREATE USER IF NOT EXISTS 'microservices_user'@'localhost' IDENTIFIED BY 'votre_mot_de_passe';

-- Donner les privilèges sur les deux bases de données
GRANT ALL PRIVILEGES ON clientservicedb.* TO 'microservices_user'@'localhost';
GRANT ALL PRIVILEGES ON carservicedb.* TO 'microservices_user'@'localhost';

-- Appliquer les changements
FLUSH PRIVILEGES;

-- Quitter MySQL
EXIT;
```

Si vous créez un utilisateur dédié, mettez à jour les fichiers `application.yml` :

```yaml
datasource:
  username: microservices_user
  password: votre_mot_de_passe
```

## ✅ Vérification de la Configuration

### 1. Vérifier que MySQL est accessible

```bash
mysql -u root -p -e "SHOW DATABASES;"
```

Vous devriez voir `clientservicedb` et `carservicedb` dans la liste.

### 2. Vérifier les tables créées

Après le démarrage des services Spring Boot :

```sql
-- Se connecter à MySQL
mysql -u root -p

-- Vérifier les tables du service Client
USE clientservicedb;
SHOW TABLES;
DESCRIBE client;

-- Vérifier les tables du service Car
USE carservicedb;
SHOW TABLES;
DESCRIBE car;
```

### 3. Vérifier les logs des services

Les logs Spring Boot devraient afficher :
- `Hibernate: create table...` (si les tables sont créées)
- `HikariPool-1 - Start completed` (connexion réussie)

## 🔍 Configuration Actuelle du Projet

### Client Service (`application.yml`)
```yaml
spring:
  datasource:
    driver-class-name: com.mysql.cj.jdbc.Driver
    url: jdbc:mysql://localhost:3306/clientservicedb?createDatabaseIfNotExist=true
    username: root
    password: ""
  jpa:
    hibernate:
      ddl-auto: update  # Crée/met à jour automatiquement les tables
    show-sql: true      # Affiche les requêtes SQL dans les logs
```

### Car Service (`application.yml`)
```yaml
spring:
  datasource:
    driver-class-name: com.mysql.cj.jdbc.Driver
    url: jdbc:mysql://localhost:3306/carservicedb?createDatabaseIfNotExist=true
    username: root
    password: ""
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
```

## 🛠️ Dépannage

### Problème : "Access denied for user 'root'@'localhost'"

**Solution :** Vérifiez votre mot de passe MySQL et mettez à jour `application.yml`

```yaml
password: "votre_mot_de_passe_mysql"
```

### Problème : "Communications link failure"

**Solutions :**
1. Vérifier que MySQL Server est démarré
2. Vérifier le port (par défaut 3306)
3. Vérifier le pare-feu Windows

### Problème : "Unknown database 'clientservicedb'"

**Solution :** Le paramètre `createDatabaseIfNotExist=true` devrait résoudre cela. Sinon, créez manuellement les bases de données (Méthode 2).

### Problème : "Driver class not found"

**Solution :** Vérifier que la dépendance MySQL est dans `pom.xml` :

```xml
<dependency>
    <groupId>mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <scope>runtime</scope>
</dependency>
```

## 📊 Structure des Tables

### Table `client` (clientservicedb)
- `id` : BIGINT (Primary Key, Auto-increment)
- `nom` : VARCHAR
- `age` : INT
- Autres champs selon votre entité Client

### Table `car` (carservicedb)
- `id` : BIGINT (Primary Key, Auto-increment)
- `brand` : VARCHAR
- `model` : VARCHAR
- `matricule` : VARCHAR
- `client_id` : BIGINT (Foreign Key référence)
- Autres champs selon votre entité Car

## 🎯 Commandes Utiles

```sql
-- Voir toutes les bases de données
SHOW DATABASES;

-- Sélectionner une base de données
USE clientservicedb;

-- Voir toutes les tables
SHOW TABLES;

-- Voir la structure d'une table
DESCRIBE client;

-- Voir les données
SELECT * FROM client;
SELECT * FROM car;

-- Supprimer une base de données (ATTENTION !)
DROP DATABASE clientservicedb;
DROP DATABASE carservicedb;
```

## 📝 Notes Importantes

1. **ddl-auto: update** - Hibernate met à jour automatiquement le schéma sans supprimer les données
2. **show-sql: true** - Utile pour le développement, à désactiver en production
3. **createDatabaseIfNotExist=true** - Crée automatiquement la base de données si elle n'existe pas
4. Les services sont déjà configurés et en cours d'exécution selon vos terminaux actifs

## ✨ Résumé Rapide

Pour la plupart des cas, vous n'avez **rien à faire** ! Les bases de données se créent automatiquement au démarrage des services Spring Boot. Assurez-vous simplement que :

1. ✅ MySQL Server est démarré
2. ✅ Le username/password dans `application.yml` est correct
3. ✅ Les services Spring Boot sont lancés

Les tables seront créées automatiquement par Hibernate !
