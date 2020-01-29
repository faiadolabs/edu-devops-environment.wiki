# Cuarto paso. Creación de forks privados y autoadministrados

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Porqué hacer un fork

En un apartado previo se describe que es necesario hacer un *fork* del repositorio del instructor para mantener la solución a una actividad de forma privada y que otros alumnos no pueden acceder sin permiso a la misma.

Un **fork** o **bifurcación** en desarrollo de software muy resumidamente es partir de un proyecto ya existente para seguir evolucionándolo sin que este nuevo proyecto se vuelva a deribar o integrar en el proyecto original. Se puede ver ejemplos de ello en el contexto del Software libre en el siguiente [artículo de la Wikipedia](https://es.wikipedia.org/wiki/Bifurcación_(desarrollo_de_software)).

En la praxis de este contexto académico que estoy describiendo, un fork permitirá que el alumno tenga una copia exacta del repositorio del profesor en su propia cuenta de bitbucket pero este con permisos totales para el alumno de administración. **Ofrece fundamentalmente dos ventajas**:

1. Así como el repositorio origen del fork es público o accesible a un grupo de alumnos, el nuevo repositorio podrá ser privado al alumno.

2. Si el repositorio origen deja de existir (porque por ejemplo finalice el curso y el instructor lo elimine), el alumno lo conservará.

**Es importante muy importante que se tenga en cuenta:**

1. Al hacer el fork NO TOCAR ni alterar el nombre del repositorio. Será útil para los mecanismos de automatización que pronto se describirán.

2. Preestablecer que el repo permita sólo Forks privados.

## Pasos a realizar por parte del alumno

## Pasos a realizar por parte del profesor