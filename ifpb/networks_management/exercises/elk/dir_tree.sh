mkdir -p elk-lab/{pipeline,nginx,api,filebeat}
cd elk-lab

cat << 'EOF' > .env
STACK_VERSION=8.17.4
EOF
