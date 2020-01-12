# Introducción y objeto

Esta wiki pretende describir un método para la recepción y corrección de actividades de programación de sistemas software en un contexto educativo.

El contenido se estructurará en dos partes fundamentales.

1. **Planteamiento de actividades y recepción de estas** por parte del instructor/docente.

2. **Corrección o validación de las actividades** empleando una estrategia ya conocida de *entrega continua*/*intregración continua* ([CD/CI](https://en.wikipedia.org/wiki/CI/CD)). De forma que la validación de las actividades sea automática y desatendida, liberando de trabajo repetitivo al instructor y permitiendo centrarse en las dificultades genuinas y particulares de cada alumno.

Es este repo se publicarán los scripts utilizados y se describirá una estrategia que fue madurando a lo largo de diferentes cursos, en parte a cómo se plantea la CD/CI en el contexto de la empresa pero, también en parte adaptando las particularidades al contexto educativo actual (ciclos de formación profesional, planteados por módulos independientes).

## Requisitos Previos

Es necesario tener conocimientos básicos sobre [SCM](https://es.wikipedia.org/wiki/Control_de_versiones) (Sistemas de Control de Versiones, fundamentalmente [GIT](https://git-scm.com).

Es un requisito tanto para el intructor como para los alumnos. Es necesario introducir o repasar contenidos sobre GIT. Para ello, el manual de referencia ha sido siempre el [libro ProGit](https://github.com/progit/progit2-es/releases/download/2.1.19/progit_v2.1.19.pdf) de *Scott Chacon* y *Ben Straub*, disponible en formato online (html) y en PDF en diferentes idiomas y el material de [documentación de la propia página git-scm.com](https://git-scm.com/doc).

**Es suficiente los cuatros primeros capítulos** de este libro. Como recurso se le ha pasado los tres primeros capítulos resaltando los aspectos más relevantes e importantes:

1. [Capítulo 1 ProGit (resaltado)](doc/progit_v2.1.2_(tema1).pdf)
2. [Capítulo 2 ProGit (resaltado)](doc/progit_v2.1.2_(tema2).pdf)
3. [Capítulo 3 ProGit (resaltado)](doc/progit_v2.1.2_(tema3).pdf)

También, dependiendo del módulo tratado, y dependiendo de las diferentes tecnologías trabajadas, también podría ser necesario conocimientos básicos de [Maven](https://maven.apache.org), [Grandle](https://gradle.org), [Docker](https://www.docker.com), [Shell Script](https://en.wikipedia.org/wiki/Shell_script), [curl](https://curl.haxx.se), etc.

## Esquema General

## Partes

1. [Recepción de actividades con GIT](RecepcionActividadesGit.md)
2. [Validacion Actividades en un entorno de Entrega e Integración Continuada](ValidacionActividadesJenkins.md)