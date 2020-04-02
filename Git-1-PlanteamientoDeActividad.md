# Primer paso. Planteamiento de una actividad en Git

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Introducción y Objeto

Lo que nos interesa es plantear una actividad y dar unas especificaciones a la misma, tanto en lo que tiene que hacer el alumno con respecto al ejercicio como a la forma de entrega, validación, corrección y cualquir otro aspecto que se quiera detallar.

**Para ello vamos a crear un repositorio GIT y redactar estas especificaciones con [el lenguaje de marcado Markdown](https://es.wikipedia.org/wiki/Markdown)**, concretamente en un fichero `README.md` que estará en la raiz de este repo.

## Por qué usar Markdown

Las ventajas de markdown y por qué se empezó a usar ya están reseñadas en su [documentación](https://markdown-guide.readthedocs.io/en/latest/). Sin embargo está bien plantearse el porqué en un contexto educativo. Las razones que me parecen importantes son las siguientes:

* Es un formato que se está estandarizando para la documentación de casi cualquir cosa. Los principales servicios de alojamientos de repositorios de código fuente reconocen este formato para su documentación. Herramientas como el propio whatsapp, Telegram se basan en una notación reducida de este. Se utilizan en populares herramientas colaborativas como Jira y Trello. Es un estándar de facto.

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

* Hacer un **breve sumario** de *"Para qué es este repo"*.

* De una u otra forma **especificar en qué consiste el ejercicio**.

* Indicar unos "*Prerequisitos*" que dejen claro qué **aspectos deberían controlar antes de ponerse a trabajar**. Es importante detallarlo sobretodo cuando se trata de un régimen modular de asignaturas en las que no necesariamente hay un orden lógico en la matrícula.

* **Especificar qué se prentende aprender o entrenar en el ejercicio**. Objetivos didácticos, competencias adquiridas, resultados de aprendizaje...

* Luego habrá una parte donde se especificará el **mecanismo de entrega**, las cosas que debe hacer *antes de ponerse a trabajar* (en qué consiste esto y el porqué de cada cosa lo detalleré más adelante):
	* Hacer un *fork*
	* Clonar el repositorio
	* Crear una rama de trabajo
	* Y otras cosas...

* **La forma en la que debe documentar su trabajo** (a parte de realizarlo). Esto implica generalmente estas cosas:
	* **Leer** un `README.md` específico sobre cómo documentar. Esto lo hago en un documento a parte para facilitarme la organización y poder utilizar un fichero u otro dependiendo del tipo de ejericico.
	* **Escribir** la propia documentación del alumno en un documento `doc/Work.md`. (En este documento es donde deben escribir lo que quieran transmitir/transmitirse sobre la realización del ejercicio al instructor o a ellos mismos cuando revisen en el futuro el ejercicio que han hecho.
	* **Versionar** en un fichero `changelog.md'. Se harán corresponder las versiones que vayan generando de su solución haciendo una descripción de cada una de ellas.

* Les intento poner un *changelog* de los **cambios que voy realizando en las especificaciones**.

* Les suerlo poner una **vista de la estructura de ficheros** y directorios que se encuentran en el repo. Esto es muy útil para proyectarlo y explicar cómo está estructurado todo, qué ficheros deben modificar (suele haber documentos de los que deben partir), y cómo organizar la solución de su actividad.

* Les suelo poner una sección para especificar **la estrategia de ramificación** que utilizo. Qué ramas utilizado y para qué utilizo cada una de ellas.

* Les suelo dar unas vagas ideas de cómo contribuir con el intructor o el resto de compañeros. Corrigiendo erratas, revisando el código que existe, mejorándolo. Suelo transmitir que pueden hacer **pull request** al repo y que además se valorará positivamente en la actividad.

* Y finalmente **con quien contactar en relación al repo**. Estos dos últimos apartados realmente forma parte de la plantilla de cualquier `README.md` de un repo cualquiera.

## Crear el repositorio y sincronizarlo con un repo remoto.

Creo el repositorio local y lo sincronizo con un repo remoto en bitbucket. Aquí realmente lo relevante es que utilizo ramas distintas para diferentes propósitos:

* **Utilizo la rama `master`**: para la especificación de requerimientos de la actividad (el enunciado), especificar también los ficheros de los que deben partir. Por ejemplo les indico que deben generar su documentación en markdown en el fichero [doc/Work.md](doc/samples/edu-apache2-configuracion/doc/Work.md). O si es una actividad en java, les genero la estructura de clases y marco con `TODO:` donde deben empezar a codificar. O defino **Interfaces** para luego poder acoplar *test automatizados*.

* **Utilizo la rama `solucionA`, `soluciónB`, etc**: para dar la solución al ejericicio como su nombre indica. Pueden ser varias diferentes obviamente. Pueden partir de puntos diferentes (como creando versiones y subversiones de una misma solución). Aquí se empieza a notar y mucho la ventaja de saber utilizar GIT con ramas.

* **Utilizo la rama `test`**: Para llevar en una rama dedicada de desarrollo toda la parte de tests automatizados. Por ejemplo para Java, JUnit, para PHP, PhpUnit o [shell scripts por ejemplo](doc/samples/edu-apache2-configuracion/test/test1.sh), para cosas más específicas, como acceder a ciertas urls o hacer otras comprobaciones.

**Es importante destacar que:**

* La rama de padre de las demás va a ser la master.
* Mantener la *solución* y los *test* en ramas diferentes permitirán compartir con los alumnos cuando se desee cada parte o incluso no compartir una de ellas.
* Mantener el enunciado como una rama permitirá ir evolucionando éste conforme los alumnos ya están trabajando con él. Recordemos que en marcos ágiles "*el cambio siempre es bienvenido*" y debemos fomentar la adaptación a este sobre todo en la industria del software.
* Mantengo todas las ramas sincronizadas con un repo remoto pero **no será este remoto el que comparta con los alumnos**. Detallaré el porqué en pasos sucesivos.

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
