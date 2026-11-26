#!/bin/bash
echo "=================================================="
echo "    LIMPEZA DE AMBIENTE DOCKER - BINÁRIO TECH"
echo "=================================================="

echo "[1/2] Removendo containers inativos (status=exited)..."
INATIVOS=$(docker ps -aq --filter "status=exited")
if [ -n "$INATIVOS" ]; then
  docker rm $INATIVOS
else
  echo "Nenhum container inativo encontrado."
fi

echo "[2/2] Removendo imagens pendentes (dangling=true)..."
docker image prune -f --filter "dangling=true"

echo "=================================================="
echo "[OK] Limpeza concluída! Recursos ativos preservados."
echo "=================================================="
