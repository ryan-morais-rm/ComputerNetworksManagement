cat << 'EOF' > elk-lab/pipeline/logstash.conf
input {
  beats {
    port => 5044
  }
}

filter {
  mutate {
    add_field => { "lab_source" => "c2-nginx" }
  }
}

output {
  elasticsearch {
    hosts => ["http://127.0.0.1:9200"]
    index => "redes-lab-%{+YYYY.MM.dd}"
  }
  stdout { codec => rubydebug }
}
EOF
