#!/bin/bash

# Gera múltiplas requisições para os gráficos do Kibana
for i in $(seq 1 10); do
  docker exec c1-zabbix-server curl -s -o /dev/null http://192.168.10.20/
  docker exec c1-zabbix-server curl -s -o /dev/null http://192.168.10.20/api/health
done
for i in $(seq 1 4); do
  docker exec c1-zabbix-server curl -s -o /dev/null http://192.168.10.20/nao-existe-$i
done

# Provoca falha de conexão com o backend (grava em /var/log/nginx/error.log)
docker stop c2-api
docker exec c1-zabbix-server curl -i http://192.168.10.20/api/health
docker start c2-api
