#!/bin/bash

# Lista os índices criados e a contagem de documentos (docs.count)
curl -s "http://192.168.10.30:9200/_cat/indices/redes-lab-*?v"

# Exibe 1 evento indexado formatado em JSON
curl -s "http://192.168.10.30:9200/redes-lab-*/_search?size=1&pretty"
