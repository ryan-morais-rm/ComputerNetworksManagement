#!/bin/bash

echo "vm.max_map_count=262144" | sudo tee /etc/sysctl.d/99-elk.conf
sudo sysctl --system
docker --version && docker compose version
