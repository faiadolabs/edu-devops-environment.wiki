# Quinto paso. Recopilación de las actividades de los alumnos y pasos a seguir por parte del instructor

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

A continuación presento una posible solución/mecanismo que trata de cumplir los siguientes objetivos:

## Objetivos

* **Recoger rápidamente todas las soluciones** de los alumnos a un ejercicio dado. Tratar de evitar que sea un proceso mecánico y manual, en forma de entregar código o documentación en un aula virtual, en un fichero tipo `zip` y con una estructura des normalizada.

* **Recoger toda la evolución en la resolución del ejericicio**. Todos los cambios que ha hecho desde que lo ha comenzado hasta que lo concluye, así como saber cuándo lo hizo, cuánto tardó, etc. Para ello es necesario el uso de un [SCM](https://es.wikipedia.org/wiki/Control_de_versiones).

* **Revisar el cumplimiento de plazos de entrega**. Al realizar los cambios en los *commits* queda reflejada la fecha del depósito en el repo.

* **Revisar lo que han trabajado en una franja de tiempo** (p. e. una sesión en el aula).

## Sincronización de los repos de cada alumno con el repo local de partida

Partiendo del [repositorio de partida](Git-1-PlanteamientoDeActividad.md), un repositorio local en la máquina del instructor, se quiere tener todas las soluciones de los alumnos que deriven del enunciado (plantillas de código, README, etc.), estean en una rama independiente. Para ello hacemos lo siguiente:

1. Se **añade como remoto** el repo del alumno
2. **Se sincroniza** el repositorio del alumno con el repositorio local.
3. Al haber creado cada alumno una rama de trabajo del tipo `rb-nombreApellido` se tendrá en el repo local **una rama con cada solución** de cada alumno.

El proceso manual sería así:

```bash
git remote add nombreApellido <url-repo-alumno>
git fetch nombreApellido rb-nombreApellido

# Para ver la solición del alumno
git checkout nombreApellido/rb-nombreApellido
```

Como este proceso es mecánico y repetitivo tanto por cada alumno como por cada módulo/ejercicio/materia/curso, se creó un script que automatiza el proceso ([edu-git-remote-addAlumnos]()). Este script debe ser ejecutado en la raiz del repo local, y debe disponer de un fichero CSV en `.git/alumnos` de este tipo:

```
nameSurname        a18username          SCL1920-    -1920.git
nameSurname        a18username          SCL1920-    -1920.git
nameSurname        a17username          SCL1920-    -1920.git
nameSurname        A18username          SCL1920-    -1920.git
```

* **La primera columna** es el nombre que le quiero dar al alumno (que me permita identificarlo claramente).
* **La segunda columna** es el username en bitbucket (que contendrá la url de su repo).
* **La tercera columna** es un prefijo que quiera poner al nombre del repo remoto del alumno.
* **La cuarta columna** es un sufijo que tendrá el nombre del repo.

Idea: Este CSV se puede obtener fácilmente el primer día de clase con una hoja de cálculo de google compartida en modo enlace con edición y que los alumnos completen en las columnas respectivas. Luego se exporta a CSV. En menos de 1 min. lo tenemos.

El proceso utilizando los scripts '[edu-git-remote-addAlumnos](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-remote-addAlumnos)' y '[edu-git-fetch-alumnos](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-fetch-alumnos)', simplifican enormemente esta tarea mecánica:

![Gif animado que muestra la ejecución de los scripts](img/edu-scripts-remoteadd-fetchAlumnos.gif)

Sobre el esquema de repositoría se podría representar lo que han hecho estos scripts de la siguiente forma:

![Gif frame1](img/esquemaDeRepos-frame6.jpg)

Por una parte los alumnos realiza sus *commits* en sus repos locales. Sincronizan con sus repos remotos en bitbucket con un *PUSH* y el instructor a través del script '[edu-git-fetch-alumnos](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-fetch-alumnos)', sincronizará la solución de cada alumno en una rama distinta en su repositorio local.

## Proceso de revisión de las actividades prácticas

El proceso de revisar las actividades sería preferible realizarlo con [algún mecanismo de automatización](Jenkins-00-ValidacionActividadesJenkins.md) como test unitarios, pruebas de integración, [IC](https://es.wikipedia.org/wiki/Integración_continua), etc...

Sin embargo si se quiere revisar algún aspecto concreto del código fuente de los alumnos, sería tan sencillo como cambiar de rama en el repositorio local del instructor con el comando:

	`git checkout SCL1920-nombreApellido`

Recorrer todas las soluciones de los alumnos con un sencillo loop y esta instrucción de checkout, se puede hacer una revisión rápida de un determinado aspecto en un fichero. Este script '[edu-git-checkout-coffeeAndCookie](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-checkout-coffeeAndCookies)' realiza este compartamiento. [Atención a la chorrada: 😅] Lo llamé así porque puedes estar tránquilamente tomando tu taza de café ☕ , mojando tranquilamente tu galleta 🍪 mientras revisas las actividades... Una demo de su uso es la siguiente:

![Gif animado del VisualCode y el script CoofeeAndCookie](img/edu-scripts-checkout-cofeeAndCookie.gif)

## Actualización del enunciado

Es muy frecuente que haya que corregir una errata en un fichero de especificación como el `README` de una actividad. En otras ocasiones se añaden a posteriori alguna especificación o nota aclaratoria o cambios en las templetas o interfaces. Estas nuevas versiones del enunciado pueden obtenerse por parte de los alumnos siguiendo las indicaciones del fichero `README`, sin embargo y a mayores, puede hacerse una solicitud al alumnos de integración de esta nueva versión de la especificación a través de un *PULL REQUEST*. Se elaboró un script ([`edu-git-bitbucket-pullRequestAlumnos`](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-bitbucket-pullRequestAlumnos)), para que utilizando la [API REST de Bitbucket](https://developer.atlassian.com/server/bitbucket/how-tos/command-line-rest/), se pueda hacer rápidamente para todos ellos. El funcionamiento sería el siguiente:

![Gif animado del VisualCode y el script edu-git-bitbucket-pullRequestAlumnos](img/edu-scripts-bitbucket-pullRequestAlumnos.gif)

Hacerlo vía *PULL request* ofrece las siguientes ventajas:

* **El alumno recibe notificación** por email de la solicitud de integración de nuevas especificaciones.
* El alumno, cuando accede a bitbucket, se lo presenta en la pantala de "*Your work*"
* **Al alumno se le presenta los detalles de lo que ha cambiado** (que ficheros, qué lineas...)
* **El instructor conoce** si el alumno se ha integrado o no el cambio.
* El **pull request es un elemento social**, permite establecer un diálogo si hay alguna duda.

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
