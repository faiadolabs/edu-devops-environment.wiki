# Validacion Actividades en un entorno de Entrega e Integración Continuada con Jenkins. Introducción

**[Volver al índice](Home.md)**

Los sistemas [IC](https://es.wikipedia.org/wiki/Integración_continua)/[CD](https://es.wikipedia.org/wiki/Entrega_continua) es algo que se ha normalizado en el sector del software. Desde el punto de vista académico que fundamentalmente estoy tratando aquí, posibilita que los alumnos acostumbren a **trabajar en estos entornos**, y facilita que el intructor **se centre en lo verdaderamente importante**, aliviándose de tareas mecánicas, repetitivas y que carecen de cualquier valor. Son desperdicio.

Las herramientas de desarrollo de software están ya integrando *en Cloud* estos procesos. [GitLab](https://about.gitlab.com), [Bitbucket](https://bitbucket.org)... y muchas otras lo asimilaron como un servicio más. Afortunadamente, y con muchos años de desarrollo, la [herramienta de software libre Jenkins](https://jenkins.io), ofrece la posibilidad de hacerlo *on premise* (sin costo) y con una versatilidad impresionante (a través de sus plugins y a través de desarrollar plugins propios).

Aquí voy a exponer cómo se adaptó este sistema al ambiente académico en el contexto del *Desarrollo de Aplicaciones* y *Administración de Sistemas*.

## Documentación a estudiar previamente

1. Por una parte, es imprescindible tener controlado <<*y digerido*>>, y <<*bien practicado*>> una estrategia de [planteamiento de actividades a través de SCM](Git-0-RecepcionActividadesGit.md).

2. Por otra parte, **es necesario plantearse cómo se van a validar las activides de los alumnos de forma automatizada**. Existen herramientas, pero es un proceso "*algo creativo*" y que exige a veces echarle imaginación. Casi todo lo que podemos "*normalizar*" o aplicar "*un modelo común*", y que luego tengamos que mecánimante tener que validar, podemos automatizarlo con scripts, programas u herramientas.

Pongo algunos ejemplos según el tipo de actividad o materia de estudio:

* **En desarrollo (programación):**
	* En Java: podemos utilizar [Maven](https://maven.apache.org) o [Gradle](https://gradle.org) y [JUnit](https://junit.org/junit5/) para automatizar la construcción y test automatizado respectivamente.
	* En PHP: podemos utilizar [Composer](https://getcomposer.org) y [PHPUnit](https://phpunit.de) para automatizar los test automatizados.
	* [Selenium](https://www.selenium.dev) como automatizador de test de interfaces gráficas.
	* Etc. (Contribuye)

* **En Sistemas y Servicios de Red:**
	* [Docker](https://www.docker.com) como herramienta de creación de entornos.
	* [Shell Script](http://trajano.us.es/~fjfj/shell/shellscript.htm) como herramienta para automatizar pruebas.
	* [Curl](https://curl.haxx.se) como agente de usuario para realizar test sobre servicios en Red.

* **En bases de datos:** *(No he experimendado por el momento)*
	* [Docker](https://www.docker.com) como herramienta de creación de entornos.
	* Lenguajes de script como Python, PHP
	* Scripts SQL

* **En Redes:** *(No he experimendado por el momento)*
	* [Docker](https://www.docker.com) como herramienta de creación de entornos y virtualización de redes.
	* [Terraform](https://www.terraform.io) para aprovisionamiento de infraestructura.
	* [Cloud Deployment Manager](https://cloud.google.com/deployment-manager). Crea y administra recursos en la nube con plantillas simples.

**Es una formación continuada en diferentes tecnologías, el tiempo desperdiciado en la realización de tareas mecánicas se reorienta al estudio y la atención individualizada.**

## Pasos para la puesta en funcionamiento del Jenkins

1. [PRIMER PASO](Jenkins-01-CrearTestAutomatizadosJenkinsFile.md): Crear test automatizados (según tipo de actividad) y crear ficheros de especificación de Jobs como JenkinsFile si aplica.

2. [SEGUNDO PASO](Jenkins-02-PonerEnFuncionamientoAndCrearSemillasDeJobsConDSL.md): Poner en funcionamiento Jenkins con todos los plugins necesarios y especificación de semillas DSL.

3. [TERCER PASO](Jenkins-03-CrearVistaJobs.md): Crear las solapas para agrupar las actividades y dar autorización a los alumnos.

4. [CUARTO PASO](Jenkins-04-Integraciones.md): [Opcional] Integrar Jenkins con otros sistemas: Telegram, DockerRegistry...

## Ventajas para el profesor

* **Evita tareas mecánicas y repetitivas** que no aportan valor académico.

* **Permite centrarse en los aspectos más relevantes** de la evaluación al alumno. Permitiendo que se enfoquen los esfuerzos en revisar soliciones genuínas e interesantes, incluso para el resto de alumnos y el propio instructor.

* **Permite una evaluación continuada** del alumno y no puntual y sólo en el momento de la entrega.

* **Permite conocer fácilmente el grado de consecución de una actividad** propuesta, teniendo un monitor de quien lo va consiguiendo y quien no.

* **La recepción de actividades es continua**.

* La validación de la actividad es **más objetiva** y con un criterio de aceptación mucho **más homogéneo**.

* Etc. (Contribuye) 

## Ventajas para el alumno

* **La entrega** de actividades es continua e inmediata.

* **La evaluación** de actividades es continua e inmediata.

* **El alumno se evita los cambios de contexto**. Por ejemplo, si una alumno considera resuelta una actividad, deja de trabajar y se pone con otra cosa. Si el instructor le indica muy posteriormente que no cumple con alguna especificación o que tiene que corregir algo, eso implica que el alumno tenga que recuperar *el hilo* de la actividad, repasarla y corregir lo indicado. Sin embargo, si inmediatamente recibe una validación de la actividad, ésta falla según Jenkins, éste puede continuar (sin cambiar de contexto y sin retardo) durante quizá unos minutos más, hasta que finalmente se le valide bien. **Evitamos desperdicios de tiempo por cambio de contexto**.

* **Monitorización de su actividad** pero también **en el contexto** de "*cómo les va al resto*" de compañeros que también están haciendo la actividad.

* No solo reciben la **espececificación** sino que van a recibir también **cómo se valida ésta** (los test).

* Etc. (Contribuye) 

## Inconveniencias

* Nos autoexigimos **mayor complejidad** de las actividades.

* No es más trabajo (se estima que puede ser casi el mismo), ni menos, porque la tecnología avanza y con ello la **necesidad de readaptación**.

* La carga de trabajo del instructor no necesariamente aumenta, ni disminuye, pero sí que experimente mayor complejidad. El trabajo exige una mayor cualificación (al prescindir de tareas mecánicas.

* Etc. (Contribuye) 

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
