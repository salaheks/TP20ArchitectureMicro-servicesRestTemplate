# Architecture Microservices avec RestTemplate

## 📋 Description du Projet

Ce projet démontre une architecture microservices complète utilisant Spring Boot et Spring Cloud. Il implémente un système de gestion de voitures et de clients communiquant entre eux.

**Points clés :**
- **Service Discovery** avec Eureka
- **API Gateway** avec Spring Cloud Gateway
- **Communication inter-services** avec RestTemplate
- **Base de données MySQL** pour la persistance

## 📸 Captures d'écran

### Architecture & Service Discovery
Le serveur **Eureka** permet l'enregistrement et la découverte dynamique des microservices.
![Eureka Dashboard](Screen/Eureka.png)

### Test des APIs
Exemples de réponses JSON lors des appels via la Gateway.

#### Lister les Voitures
Récupération de la liste des voitures avec les informations complètes de leurs propriétaires (Clients).
![Liste des Voitures](Screen/Get-CAR.png)

#### Récupérer une Voiture par ID
Détail d'une voiture spécifique avec son client associé.
![Détail Voiture](Screen/Get-CARByID.png)

## 🏗️ Architecture Technique

```
┌─────────────────┐
│  Eureka Server  │ (Port 8761)
│  Discovery      │
└────────┬────────┘
         │
         │ Enregistrement
         │
    ┌────┴────────────────────────┐
    │                             │
┌───▼──────┐              ┌───────▼─────┐
│ Gateway  │              │  Services   │
│ (8888)   │◄─────────────┤  - Client   │ (8081)
│          │              │  - Car      │ (8082)
└──────────┘              └─────────────┘
```

## 📦 Modules

### 1. **eureka-server** (Port: 8761)
Service de découverte qui permet aux microservices de se trouver mutuellement.
**Accès**: http://localhost:8761

### 2. **client-service** (Port: 8081)
Gère les opérations CRUD sur les clients.
**Base de données**: `clientservicedb`

### 3. **car-service** (Port: 8082)
Gère les voitures et récupère les informations des clients associés via RestTemplate.
**Base de données**: `carservicedb`

### 4. **gateway-service** (Port: 8888)
Point d'entrée unique pour accéder à tous les microservices.

## 🚀 Démarrage Rapide

### Configuration Base de Données
Des scripts SQL sont disponibles dans le dossier `sql-scripts/` pour initialiser vos données.

```bash
# Insérer les données de test
mysql -u root -p < sql-scripts/insert-all-data.sql
```

### Lancement des Services

1. **Eureka Server**
```bash
mvn spring-boot:run -pl eureka-server
```

2. **Client Service**
```bash
mvn spring-boot:run -pl client-service
```

3. **Car Service**
```bash
mvn spring-boot:run -pl car-service
```

4. **Gateway Service**
```bash
mvn spring-boot:run -pl gateway-service
```

## 🧪 Tests des APIs

### Via Gateway (Recommandé)

#### Lister les clients
```bash
curl http://localhost:8888/SERVICE-CLIENT/api/client
```

#### Lister les voitures
```bash
curl http://localhost:8888/SERVICE-CAR/api/car
```

## 🛠️ Technologies Utilisées

- **Spring Boot 3.1.5**
- **Spring Cloud 2022.0.4** (Gateway, Eureka)
- **Spring Data JPA** & **MySQL**
- **RestTemplate**
- **Lombok**

## 👨‍🎓 Objectifs Pédagogiques

Ce projet permet d'apprendre :
1. Architecture microservices de base
2. Service discovery et enregistrement dynamique
3. API Gateway et routage
4. Communication synchrone entre services
5. Configuration externalisée

---
**Auteur**: salahekss
