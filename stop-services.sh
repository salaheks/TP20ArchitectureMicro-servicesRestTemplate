#!/bin/bash

# Script d'arrêt pour l'architecture microservices
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${YELLOW}Arrêt des services microservices...${NC}\n"

# Fonction pour arrêter un service
stop_service() {
    SERVICE_NAME=$1
    PID_FILE="logs/${SERVICE_NAME}.pid"
    
    if [ -f "$PID_FILE" ]; then
        PID=$(cat $PID_FILE)
        if ps -p $PID > /dev/null 2>&1; then
            echo -e "${YELLOW}Arrêt de ${SERVICE_NAME} (PID: ${PID})...${NC}"
            kill $PID
            rm $PID_FILE
            echo -e "${GREEN}✓ ${SERVICE_NAME} arrêté${NC}"
        else
            echo -e "${YELLOW}⚠️  ${SERVICE_NAME} n'est pas en cours d'exécution${NC}"
            rm $PID_FILE
        fi
    else
        echo -e "${YELLOW}⚠️  Fichier PID non trouvé pour ${SERVICE_NAME}${NC}"
    fi
}

# Arrêter les services dans l'ordre inverse
stop_service "gateway-service"
stop_service "car-service"
stop_service "client-service"
stop_service "eureka-server"

echo -e "\n${GREEN}✓ Tous les services ont été arrêtés${NC}\n"
