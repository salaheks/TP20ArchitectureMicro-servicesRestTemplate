#!/bin/bash

# Script de démarrage pour l'architecture microservices
# Couleurs pour l'affichage
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}   Architecture Microservices - Script de démarrage${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"

# Vérifier que MySQL est disponible
echo -e "\n${YELLOW}[1/5] Vérification de MySQL...${NC}"
if ! command -v mysql &> /dev/null; then
    echo -e "${YELLOW}⚠️  MySQL CLI non trouvé. Assurez-vous que MySQL Server tourne sur localhost:3306${NC}"
else
    echo -e "${GREEN}✓ MySQL CLI trouvé${NC}"
fi

# Compiler le projet
echo -e "\n${YELLOW}[2/5] Compilation du projet...${NC}"
mvn clean install -DskipTests
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Compilation réussie${NC}"
else
    echo -e "\n❌ Erreur de compilation"
    exit 1
fi

# Fonction pour démarrer un service
start_service() {
    SERVICE_NAME=$1
    PORT=$2
    
    echo -e "\n${YELLOW}Démarrage de ${SERVICE_NAME} sur le port ${PORT}...${NC}"
    cd $SERVICE_NAME
    mvn spring-boot:run > ../logs/${SERVICE_NAME}.log 2>&1 &
    SERVICE_PID=$!
    echo $SERVICE_PID > ../logs/${SERVICE_NAME}.pid
    cd ..
    echo -e "${GREEN}✓ ${SERVICE_NAME} démarré (PID: ${SERVICE_PID})${NC}"
}

# Créer le dossier logs
mkdir -p logs

# Démarrer Eureka Server
echo -e "\n${YELLOW}[3/5] Démarrage d'Eureka Server...${NC}"
start_service "eureka-server" "8761"
echo -e "${BLUE}Attente de 20 secondes pour qu'Eureka soit prêt...${NC}"
sleep 20

# Démarrer Client Service
echo -e "\n${YELLOW}[4/5] Démarrage du Client Service...${NC}"
start_service "client-service" "8081"
sleep 10

# Démarrer Car Service
echo -e "\n${YELLOW}Démarrage du Car Service...${NC}"
start_service "car-service" "8082"
sleep 10

# Démarrer Gateway
echo -e "\n${YELLOW}[5/5] Démarrage de la Gateway...${NC}"
start_service "gateway-service" "8888"
sleep 10

echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ Tous les services sont démarrés !${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"

echo -e "\n📊 ${YELLOW}URLs des services :${NC}"
echo -e "  🔍 Eureka Dashboard : ${BLUE}http://localhost:8761${NC}"
echo -e "  🚪 Gateway          : ${BLUE}http://localhost:8888${NC}"
echo -e "  👤 Client Service   : ${BLUE}http://localhost:8081/api/client${NC}"
echo -e "  🚗 Car Service      : ${BLUE}http://localhost:8082/api/car${NC}"

echo -e "\n📝 ${YELLOW}Accès via Gateway :${NC}"
echo -e "  ${BLUE}http://localhost:8888/SERVICE-CLIENT/api/client${NC}"
echo -e "  ${BLUE}http://localhost:8888/SERVICE-CAR/api/car${NC}"

echo -e "\n📋 ${YELLOW}Logs des services :${NC}"
echo -e "  tail -f logs/eureka-server.log"
echo -e "  tail -f logs/client-service.log"
echo -e "  tail -f logs/car-service.log"
echo -e "  tail -f logs/gateway-service.log"

echo -e "\n🛑 ${YELLOW}Pour arrêter tous les services :${NC}"
echo -e "  ./stop-services.sh"

echo -e "\n${GREEN}Bon développement ! 🚀${NC}\n"
