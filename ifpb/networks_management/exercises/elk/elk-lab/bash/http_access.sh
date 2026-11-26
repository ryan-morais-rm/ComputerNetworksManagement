#!/bin/bash

# Requisições válidas (HTTP 200)
docker exec c1-zabbix-server curl -i http://192.168.10.20/
docker exec c1-zabbix-server curl -i http://192.168.10.20/api/health

# Rota inexistente (HTTP 404)
docker exec c1-zabbix-server curl -i http://192.168.10.20/pagina-inexistente

# Erro controlado na aplicação Python (HTTP 500)
docker exec c1-zabbix-server curl -i http://192.168.10.20/api/erro
