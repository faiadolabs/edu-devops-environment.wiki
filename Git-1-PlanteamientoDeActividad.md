# Primer paso. Planteamiento de una actividad en Git

**[Lista de pasos](RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Introducción y Objeto

Lo que nos interesa es plantear una actividad y dar unas especificaciones a la misma, tanto en lo que tiene que hacer el alumno con respecto al ejercicio como a la forma de entrega, validación, corrección y cualquir otro aspecto que se quiera detallar.

**Para ello vamos a crear un repositorio GIT y redactar estas especificaciones con [el lenguaje de marcado Markdown](https://es.wikipedia.org/wiki/Markdown)**, concretamente en un fichero `README.md` que estará en la raiz de este repo.

## Por qué usar Markdown

Las ventajas de markdown y por qué se empezó a usar ya están reseñadas en su [documentación](https://markdown-guide.readthedocs.io/en/latest/). Sin embargo está bien plantearse el porqué en un contexto educativo. Las razones que me parecen importantes son las siguientes:

* Generamos la documentación **en texto plano**. Idependientemente de que a partir su sencilla  notación en texto plano podamos darle un formato limpio y agradable a la lectura, que sea en texto plano facilita:
	* **Controlar el versionado con GIT**, de forma que podamos ver las diferencias que se van realizando en cada versión. Comparar fácilmente versiones previas de este fichero.
	* **Usar cualquier herramienta para su edición**, desde un simple bloc de notas, hasta un editor en terminal (`vim`, `nano`, `emacs`, ...), los propios IDEs que en su mayoría ya traen complementos a esta notación preinstalados; Y prescindiendo de herramientas mucho más pesadas o propietarias como un Microsoft Word...

* Utilizamos una **estructura en la documentación mucho más simple y homogénea** para todos los alumnos, y de esta forma, facilitar la labor de revisión por parte del instructor.

* **Envitamos la generación de ["desperdicio"](https://samuelcasanova.com/2014/03/los-7-desperdicios-del-desarrollo-de-software-i/)** (concepto LEAN) como creación de portadas por parte del alumno, que dé  un estilo personalizado a la documentación, alineación de márgenes, centrado de imágenes, "colorines", etc. etc. que no aportan nada relevante a su proceso de aprendizaje.

## Crear las especificaciones en un documento README

Un ejemplo de especificación podría ser el siguiente: [README.md](doc/samples/edu-apache2-configuracion/README.md)

La estructura de la documentación en el repo podría ser algo así:

```bash
.
├── README.md
└── doc
    ├── README.md
    ├── Work.md
    └── changelog.md
```

El fichero `README.md` raiz es un poco a gusto de cada uno. Personalmente **me gusta hacer lo siguiente**:

* Hacer un breve sumario de *"Para qué es este repo"*.

* De una u otra forma especificar en qué consiste el ejercicio.

* Indicar unos "Prerequisitos" que dejen claro qué aspectos deberían controlar antes de ponerse a trabajar. Es importante detallarlo sobretodo cuando se trata de un régimen modular de asignaturas en las que no necesariamente hay un orden lógico en la matrícula.
* Especificar qué se prentende aprender o entrenar en el ejercicio. Objetivos didácticos, competencias adquiridas, resultados de aprendizaje...

* Luego habrá una parte donde se especificará el mecanismo de entrega, las cosas que debe hacer *antes de ponerse a trabajar* (en qué consiste esto y el porqué de cada cosa lo detalleré más adelante):
	* Hacer un *fork*
	* Clonar el repositorio
	* Crear una rama de trabajo
	* Y otras cosas...

* La forma en la que debe documentar su trabajo (a parte de realizarlo). Esto implica generalmente estas cosas:
	* Leer un `README.md` específico sobre cómo documentar. Esto lo hago en un documento a parte para facilitarme la organización y poder utilizar un fichero u otro dependiendo del tipo de ejericico.
	* Escribir la propia documentación del alumno en un documento `doc/Work.md`. (En este documento es donde deben escribir lo que quieran transmitir/transmitirse sobre la realización del ejercicio al instructor o a ellos mismos cuando revisen en el futuro el ejercicio que han hecho.
	* Un fichero `changelog.md' donde harán corresponder las versiones que vayan generando de su solución haciendo una descripción de cada una de ellas.

* Les intento poner un *changelog* de los cambios que voy realizando en las especificaciones.

* Les suerlo poner una vista de la estructura de ficheros y directorios que se encuentran en el repo. Esto es muy útil para proyectarlo y explicar cómo está estructurado todo, qué ficheros deben modificar (suele haber documentos de los que deben partir), y cómo organizar la solución de su actividad.

* Les suelo dar unas vagas ideas de cómo contribuir con el intructor o el resto de compañeros. Corrigiendo erratas, revisando el código que existe, mejorándolo. Suelo transmitir que pueden hacer **pull request** al repo y que además se valorará positivamente en la actividad.

* Y finalmente con quien contactar en relación al repo. Estos dos últimos apartados realmente forma parte de la plantilla de cualquier README de un repo cualquiera.

## Crear el repositorio y sincronizarlo con un repo remoto.

