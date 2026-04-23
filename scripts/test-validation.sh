#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo "=== Validation du TP2 DevOps ==="

echo ""
echo "--- Test 1 : L'application répond ---"
RESPONSE=$(curl -s http://localhost:5000/)
if echo "$RESPONSE" | grep -q "INPTIC"; then
    echo -e "${GREEN}OK${NC} - App Flask répond : $RESPONSE"
else
    echo -e "${RED}FAIL${NC} - App Flask ne répond pas"
fi

echo ""
echo "--- Test 2 : Les métriques remontent ---"
METRICS=$(curl -s http://localhost:5000/metrics | grep app_requests_total | head -1)
if [ -n "$METRICS" ]; then
    echo -e "${GREEN}OK${NC} - Métriques disponibles : $METRICS"
else
    echo -e "${RED}FAIL${NC} - Métriques non disponibles"
fi

echo ""
echo "--- Test 3 : Prometheus scrape OK ---"
HEALTH=$(curl -s "http://localhost:9090/api/v1/targets" | python3 -m json.tool | grep health | head -1)
if echo "$HEALTH" | grep -q "up"; then
    echo -e "${GREEN}OK${NC} - Prometheus scrape actif : $HEALTH"
else
    echo -e "${RED}FAIL${NC} - Prometheus ne scrape pas l'app"
fi

echo ""
echo "--- Test 4 : Grafana accessible ---"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://admin:admin123@localhost:3000/api/health)
if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}OK${NC} - Grafana accessible (HTTP $HTTP_CODE)"
else
    echo -e "${RED}FAIL${NC} - Grafana non accessible (HTTP $HTTP_CODE)"
fi

echo ""
echo "=== Validation terminée ==="
