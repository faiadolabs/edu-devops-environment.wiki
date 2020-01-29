#!/bin/bash
source $(dirname "$0")/lib/functions.sh

path=${0%/*}
echo -e "${blue}************** COMPROBANDO ACCESIBILIDAD AL SERVER **************${default}"

# Según especificaciones, http://localhost:8080/privado/ debe dar Unauthorized (401)
is_http_code "http://localhost:8080/privado/" 401
is_http_code "http://localhost:8080/privado/maria.priv" 401
is_http_code "http://localhost:8080/privado/paco.priv" 401
is_http_code "http://localhost:8080/privado/comun-profesores/" 401
is_http_code "http://localhost:8080/privado/comun-alumnos/" 401
is_http_code "http://localhost:8080/privado/comun-profesores/" 401
is_http_code "http://localhost:8080/privado/comun-alumnos/alumnos.priv" 401
is_http_code "http://localhost:8080/privado/comun-profesores/profesores.priv" 401

# Credenciales
user_maria="maria"
pass_maria="mar1a"
user_paco="paco"
pass_paco="pac0"

# Segun especificaciones María
result=$(curl -u $user_maria:$pass_maria --silent --digest http://localhost:8080/privado/maria.priv)
variable_contains_string "$result" "Contenido de Maria"

result=$(curl -u $user_maria:$pass_maria --silent --digest http://localhost:8080/privado/comun-profesores/profesores.priv)
variable_contains_string "$result" "Contenido de Profesores"

result=$(curl -u $user_maria:$pass_maria --silent --digest http://localhost:8080/privado/comun-alumnos/alumnos.priv)
variable_contains_string "$result" "Contenido de Alumnos"

# Según especificaciones Paco
result=$(curl -u $user_paco:$pass_paco --silent --digest http://localhost:8080/privado/paco.priv)
variable_contains_string "$result" "Contenido de Paco"

result=$(curl -u $user_paco:$pass_paco --silent --digest http://localhost:8080/privado/comun-alumnos/alumnos.priv)
variable_contains_string "$result" "Contenido de Alumnos"

is_http_code "http://localhost:8080/privado/comun-profesores/profesores.priv" 401

if [ "$INCORRECT" == "YES" ]; then
    echo -e "\n\n${red}No se han validado todos los test${default}"
    exit 1
fi

exit 0