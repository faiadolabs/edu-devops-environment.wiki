#!/bin/bash
source $(dirname "$0")/lib/functions.sh

path=${0%/*}
echo -e "${blue}************** COMPROBANDO ACCESIBILIDAD AL SERVER **************${default}"

# Según especificaciones, debe ser accesible toda la estructura de ficheros suministrada
is_downloable_file "http://localhost:8080/index.html" $path/../var/www/html/index.html
is_downloable_file "http://localhost:8080/indice.html" $path/../var/www/html/indice.html
is_downloable_file "http://localhost:8080/personal/alumnos.html" $path/../var/www/html/personal/alumnos.html
is_downloable_file "http://localhost:8080/personal/profesores.html" $path/../var/www/html/personal/profesores.html

# Según especificaciones, debe servir por defecto el fichero indice.html en la raiz
is_downloable_file "http://localhost:8080/" $path/../var/www/html/indice.html

# Según especificaciones, http://localhost:8080/personal/ debe dar Forbidden (403)
is_http_code "http://localhost:8080/personal/" 403

# Según especificaciones, http://localhost:8080/xyz debe dar "Not found" (404)
is_http_code "http://localhost:8080/xyz" 404
request_contains_string "http://localhost:8080/xyz" "The resource you requested is not found"

# Según especificaciones, se debe poder acceder a apuntes/file.pdf
is_http_code "http://localhost:8080/apuntes" 301
is_downloable_file "http://localhost:8080/apuntes/file.pdf" $path/../home/administrador/apuntes/file.pdf

# Según especificaciones, se debe acceder al portal de la xunta (https://www.xunta.gal/) desde http://localhost:8080/portal
is_http_code "http://localhost:8080/portal" 302
request_contains_string "http://www.educacionyfp.gob.es/portada.html" "<title>Inicio - Ministerio de Educación"
request_contains_string "http://localhost:8080/portal" "<title>Inicio - Ministerio de Educación"

# COMPROBACIÓN DE QUE LAS PETICIONES CON curl SON CORRECTAS
echo -e "${blue}************** COMPROBANDO curl **************${default}"

# Ejecución de las peticiones:
bash $path/../curl/e01.sh

# Comprobación de las peticiones
is_downloable_file "http://localhost:8080/index.html" $path/../curl/resultados/index.out                    #01
is_downloable_file "http://localhost:8080/indice.html" $path/../curl/resultados/indice.out                  #02
is_downloable_file "http://localhost:8080/personal/alumnos.html" $path/../curl/resultados/alumnos.out       #03
is_downloable_file "http://localhost:8080/personal/profesores.html" $path/../curl/resultados/profesores.out #04
is_downloable_file "http://localhost:8080/" $path/../curl/resultados/root.out                               #05
is_downloable_file "http://localhost:8080/xyz" $path/../curl/resultados/notFound.out                        #06
is_downloable_file "http://localhost:8080/apuntes/file.pdf" $path/../curl/resultados/apuntesPDF.out         #07
file_contains_string $path/../curl/resultados/mec.out "<title>Inicio - Ministerio de Educación"             #08

if [ "$INCORRECT" == "YES" ]; then
    echo -e "\n\n${red}No se han validado todos los test${default}"
    exit 1
fi

exit 0