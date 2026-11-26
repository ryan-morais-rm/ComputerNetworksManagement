#!/bin/bash

docker exec c2-nginx tail -n 10 /var/log/nginx/access.log
docker exec c2-nginx tail -n 5 /var/log/nginx/error.log
