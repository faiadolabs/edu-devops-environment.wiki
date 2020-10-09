# Recepción de Actividades con GIT. Introducción

**[Volver al índice](Home.md)**

Siempre que se trabaje con código fuente, ya sea un proyecto de **desarrollo de una aplicación Software** o bien para **desarrollo y mantenimiento de scripts** de automatización de sistemas; Siempre será conveniente mantenerlo bajo un Sistema de Control de Versiones o [SCM](https://es.wikipedia.org/wiki/Control_de_versiones).

Es uno de los requisitos básicos en un modelo de madurez de un Proceso Software como [CMMI](https://es.wikipedia.org/wiki/Capability_Maturity_Model) y por ello, **se ha estandarizado su uso en cualquier ambiente profesional. Cualquier empresa va a mantener todo código fuente en un SCM y fundamentalmente en GIT**.

**Es imprescindible que un alumno de un ciclo profesional** de Desarrollo de Aplicaciones Informáticas o de Administración de Sistemas **tenga conocimientos solventes sobre estas herramientas**.

Por los motivos previos, cualquier entrega de código fuente sería  muy conveniente hacerlo con esta herramienta que debiera ser tratada, según mi opinión, como un **aspecto trasversal a todos los módulos/asignaturas de un ciclo de informática**.

## Documentación a estudiar previamente

Es necesario tener conocimientos básicos sobre [SCM](https://es.wikipedia.org/wiki/Control_de_versiones) (Sistemas de Control de Versiones, fundamentalmente [GIT](https://git-scm.com).

Es un requisito tanto para el intructor como para los alumnos. Es necesario introducir o repasar contenidos sobre GIT. Para ello, el manual de referencia ha sido siempre el [libro ProGit](https://github.com/progit/progit2-es/releases/download/2.1.19/progit_v2.1.19.pdf) de *Scott Chacon* y *Ben Straub*, disponible en formato online (html) y en PDF en diferentes idiomas y el material de [documentación de la propia página git-scm.com](https://git-scm.com/doc).

**Es suficiente los cuatros primeros capítulos** de este libro. Como recurso y apoyo se comparte con los alumnos los tres primeros capítulos, resaltando los aspectos más relevantes e importantes:

1. [Capítulo 1 ProGit (resaltado)](doc/progit_v2.1.2_(tema1).pdf)
2. [Capítulo 2 ProGit (resaltado)](doc/progit_v2.1.2_(tema2).pdf)
3. [Capítulo 3 ProGit (resaltado)](doc/progit_v2.1.2_(tema3).pdf)

## Pasos para crear un entorno de realización de actividades

1. [PRIMER PASO](Git-1-PlanteamientoDeActividad.md): Depositar un recurso o el **planteamiento de una actividad** en un repositorio local y sincronizado en un repositorio en Bitbucket.

2. [SEGUNDO PASO](Git-2-RegistroEnBitbucket.md): **Licencia para ámbito académico de Atlassian** para el instructor. Registro de alumnos en Bitbucket y creación de grupos de alumnos. Motivos por la elección de este servicio.

3. [TERCER PASO](Git-3-RepositorioOrigenForks.md): Compartir repositorios al grupo para que los alumnos contribuyan al mismo, bien aportando correcciones o sugerencias, solicitudes de aclaración de especificaciones de una actividad, o cualquier otra cosa en la que **el alumno pueda contribuir a mejorar los recursos didácticos**. *Pull requests*.

4. [CUARTO PASO](Git-4-RepositorioForkActividad.md): Creación de sus propios **repositorios privados** (**forks del repositorio del profesor**) donde los alumnos pueden tener su solución a la actividad. Otorgamiento de permisos de acceso al instructor. Y método de obtención de novedades sobre la actualización o corrección de las especificaciones.

5. [QUINTO PASO](Git-5-ScriptEduGit.md): **Obtención de actividad de los alumnos** por parte del instructor. Scripts. Creación de sugerencias a los alumnos.

6. [SEXTO PASO](Git-6-ArchivoBranchesAlumnos.md): **Archivo** de actividades de alumnos curso tras curso.

## Ventajas para el profesor

* **Histórico de cambios realizados por el alumno**. Cada cambio depositado en el repositorio es relativo a una fecha por lo que el seguimiento de las actividades ofrece más posibilidades. Si en una determinada sesión el instructor pide a los alumnos que trabajen en una determinada actividad, se puede pedir que al finalizar la sesión realicen un push de los commits creados durante ese tiempo (sea cual sea lo que han avanzado), pudiendo **ver en qué han trabajado en esa ventana temporal**. En la realización de una prueba (tipo examen), realizar un push de un commit es una **evidencia del trabajo que han hecho**, con sello de tiempo. Si en la hoja del examen copian el checksum del commit y firman debajo, se puede consider fiable la entrega.

* **Automatiación de la recepción de todas las actividades de los alumnos**. Simplemente con la ejecución de un script o consumido por cualquier otro sistema de validación, como Jenkins, ejemplo.

* **Posibilidad de plantear trabajo en Equipo** y **posibilidad de conocer el trabajo aportado por cada miembro** dado el código depositado por estos.

* **Posibilidad de plantear cambios durante el transcurso de la actividad** por parte de los alumnos. Recordemos que en contextos ágiles, *"el cambio es bienvenido"*. Con [Pull Requests](https://www.atlassian.com/es/git/tutorials/making-a-pull-request), por ejemplo.

* **Posibilidad de mantener en diferentes ramas** el punto de partida de una actividad (enunciado), una solución planteada, un test automatizado que validará la actividad, o cualquier otra entrega que puede ser compartida con los alumnos individualmente.

* **Mayor correspondencia del trabajo que realizarán los alumnos en el contexto de la empresa** y las actividades didácticas propuestas en el contexto educativo, manejando herramientas como nexo de unión con este como GIT, IDEs, herramientas de Integración Contínua, técnicas de programación como [XP](https://es.wikipedia.org/wiki/Programación_extrema), [TDD](https://es.wikipedia.org/wiki/Desarrollo_guiado_por_pruebas), ect.

## Ventajas para el alumno

* Posibilidad de llevar un **seguimiento del trabajo y de volver hacia atrás a versiones previa**. Permiten realizar cambios en las actividades de forma que se puedan deshacer estos hacia la versión funcional que habían alcanzado previamente. O gracias al uso de ramas, planteamiento de soluciones alternativas.

* **Posibilidad de compartir más fácilmente código entre entornos diferentes de desarrollo** como el ordenador de la propia aula y el ordenador personal donde deben continuar con el desarrollo de sus  actividades propuestas.

* Posibilidad de **compartir** en todo momento el desarrollo de su práctica **con el profesor**, de forma que el planteamiento de dudas, o petición de ayuda para que puedan desbloquearse y poder continuar con su práctica es inmediato.

* Posibilidad de **trabajar en grupo tal y como tendrán que hacer en un contexto laboral**.

* **Práctica de las herramientas** con las que trabajará en un entorno profesional.

* **Mejor organización, documentación y normalización del trabajo** realizado en sus estudios, permitiendo que pueda formar parte de su biblioteca de ejemplos.

## Inconveniencias

**Introduce complejidad inevitablemente mientras el alumno no adquiera cierta práctica** y comprensión de los conceptos primitivos de esta tecnología. La curva de aprendizaje.

En términos de una curva de *Aprendizaje/Tiempo*, es empinada puesto que **en poco tiempo se consiguen capacidades que mejoran significativamente las posibilidades del alumno** que le ayudarán en el proceso aprendizaje en materia de programación. Para volver a versiones previas funcionales, para deshacer cambios, etiquetarlos, para trabajar en equipo, etc.

En términos de una curva de *Esfuerzo/Tiempo*, es empinada en cuanto a que GIT no es una herramienta trivial por las múltiples posibilidades que ofrece y particularmente en el manejo de diferentes ramas de desarrollo e integración entre ellas. En pocas horas, se puede lograr un dominio de GIT suficiente para manejarse con él, pero **exige esa capacidad de esfuerzo de leer la documentación desde el principio y parándose detenidamente a entender cada punto de sus fundamentos**, que luego permitirán resolver problemas enteniendo por qué se producen y no manejarlo de forma meramente mecánica.

![](https://upload.wikimedia.org/wikipedia/commons/b/bb/180px-Steeplearningcurve1_es.png) ![](https://upload.wikimedia.org/wikipedia/commons/8/8a/180px-Steeplearningcurve0_es.png)

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.