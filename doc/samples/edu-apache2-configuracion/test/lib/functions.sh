#!/bin/bash

# Colors: https://misc.flogisoft.com/bash/tip_colors_and_formatting

green='\033[32m'
red='\033[31m'
blue='\033[34m'
default='\033[39m' # Default Color

ok="${green}[OK]${default} "
fallo="${red}[FALLO]${default} "


is_downloable_file(){
    curl -qL $1 -o file.out > /dev/null 2>&1
    diff --brief file.out $2 > /dev/null 2>&1
    comp_value=$?
    rm file.out > /dev/null 2>&1

    case $comp_value in
        1)
            echo -e "${fallo}No se corresponde con lo esperado o no es posible acceder a $1"
            INCORRECT='YES'
        ;;
        2)
            echo -e "${fallo}No existe el fichero $2 con el cual comparar la salida de $1"
            INCORRECT='YES'
        ;;
        0)
            echo -e "${ok}Acceso correcto a $1"
        ;;
        *)
            echo -e "${fallo}Error inesperado al acceder a $1"
            INCORRECT='YES'
        ;;
    esac
}

is_http_code(){
    code=$(curl --insecure -s -o /dev/null -w "%{http_code}" $1)
    if [ $code -eq $2 ]; then
        echo -e "${ok}Se esperaba el códido HTTP $2 en $1"
    else
        echo -e "${fallo}Se esperaba el códido HTTP $2 y se obtubo el código $code en $1"
        INCORRECT='YES'
    fi
}

request_contains_string(){
    curl -qL $1 -o file.out > /dev/null 2>&1
    cat file.out | grep -q "$2"
    if [ $? -eq 0 ] ; then
        echo -e "${ok}Se esperaba la frase '$2' en $1"
    else
        echo -e "${fallo}Se esperaba la frase '$2' en $1"
        INCORRECT='YES'
    fi
    rm file.out > /dev/null 2>&1
}

variable_contains_string(){
    echo $1 | grep -q "$2"
    if [ $? -eq 0 ] ; then
        echo -e "${ok}Se esperaba la frase '$2' en resultado de la petición"
    else
        echo -e "${fallo}Se esperaba la frase '$2' en resultado de la petición"
        INCORRECT='YES'
    fi
    
}

file_contains_string(){
    cat $1 | grep -q "$2"
    if [ $? -eq 0 ] ; then
        echo -e "${ok}Se esperaba la frase '$2' en $1"
    else
        echo -e "${fallo}Se esperaba la frase '$2' en $1"
        INCORRECT='YES'
    fi
    rm file.out > /dev/null 2>&1
}