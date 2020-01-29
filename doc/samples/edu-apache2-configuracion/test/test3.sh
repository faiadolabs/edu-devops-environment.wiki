#!/bin/bash
source $(dirname "$0")/lib/functions.sh

path=${0%/*}
echo -e "${blue}************** COMPROBANDO ACCESIBILIDAD AL SERVER **************${default}"

# Según especificaciones, https://localhost:443 debe dar OK (200)
is_http_code "http://localhost:8081" 200
is_http_code "http://localhost:8082" 200
is_http_code "http://localhost:8083" 200
is_http_code "http://localhost:8084" 200

# Segun especificaciones debe retornar una plantilla distinta en los puertos 8081 8082 8083 y 8084
result=$(curl --silent http://localhost:8081)
variable_contains_string "$result" "Designing a product is designing a relationship"

result=$(curl --silent http://localhost:8082)
variable_contains_string "$result" "Messes Make Memories"

result=$(curl --silent http://localhost:8083)
variable_contains_string "$result" "Designers are meant to be loved, not to be understood"

result=$(curl --silent http://localhost:8084)
variable_contains_string "$result" "The main reason"


if [ "$INCORRECT" == "YES" ]; then
    echo -e "\n\n${red}No se han validado todos los test${default}"
    exit 1
fi

exit 0