#!/bin/bash
source $(dirname "$0")/lib/functions.sh

path=${0%/*}
echo -e "${blue}************** COMPROBANDO ACCESIBILIDAD AL SERVER **************${default}"

# Según especificaciones, https://localhost:443 debe dar OK (200)
is_http_code "https://localhost" 200

# Segun especificaciones debe retornar una plantilla concreta
result=$(curl --insecure --silent https://localhost)
variable_contains_string "$result" "Designing a product is designing a relationship"

# Se recoge información sobre el certificado
echo | openssl s_client -showcerts -servername localhost -connect localhost:443 2>/dev/null | openssl x509 -inform pem -noout -text > infoCert
result=$(cat infoCert)
variable_contains_string "$result" "Issuer: C=ES"
variable_contains_string "$result" "L=Santiago de Compostela, O=IES, CN=localhost/emailAddress=admin@localhost"

if [ "$INCORRECT" == "YES" ]; then
    echo -e "\n\n${red}No se han validado todos los test${default}"
    exit 1
fi

exit 0