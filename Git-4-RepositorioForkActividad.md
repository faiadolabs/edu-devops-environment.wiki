# Cuarto paso. Creación de forks privados y auto administrados y pasos a seguir por parte del alumno

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Porqué hacer un fork

En un apartado previo se describe que es necesario hacer un *fork* del repositorio del instructor para mantener la solución a una actividad de forma privada y que otros alumnos no pueden acceder sin permiso a la misma.

Un **fork** o **bifurcación** en desarrollo de software muy resumidamente es partir de un proyecto ya existente para seguir evolucionándolo sin que este nuevo proyecto se vuelva a deribar o integrar en el proyecto original. Se puede ver ejemplos de ello en el contexto del Software libre en el siguiente [artículo de la Wikipedia](https://es.wikipedia.org/wiki/Bifurcación_(desarrollo_de_software)).

En la praxis de este contexto académico que estoy describiendo, un fork permitirá que el alumno tenga una copia exacta del repositorio del profesor en su propia cuenta de bitbucket pero este con permisos totales para el alumno de administración. **Ofrece fundamentalmente dos ventajas**:

1. Así como el repositorio origen del fork es público o accesible a un grupo de alumnos, el nuevo repositorio podrá ser privado al alumno.

2. Si el repositorio origen deja de existir (porque por ejemplo finalice el curso y el instructor lo elimine), el alumno lo conservará.

**Es importante muy importante que se tenga en cuenta:**

1. **Al hacer el fork NO TOCAR ni alterar el nombre del repositorio**. Será útil para los mecanismos de automatización que pronto se describirán.

2. **Preestablecer** que el repo permita **sólo Forks privados**.

## Pasos a realizar por parte del alumno

### Antes de ponerte a trabajar...

#### Haz un fork del repositorio original

Haz un fork del repositorio original y **configúralo de forma privada** (la actividad propuesta es individual ;)
Habilita las issues y **otorga permisos de escritura al profesor** en tu repo. 

> **Muy importante**: el usuario del profesor en bitbucket se te indicará en clase. Asegúrate que es el correcto y que el profesor te ha facilitado (tiene varios).

**[PUNTUALIZACIÓN IMPORTANTE](Git-7-UsarDosCuentasDeBitbucket)**

#### Clona el repositorio en tu máquina de trabajo

```bash
git clone <url de tu fork>
```

#### Crea tu rama (personal) de trabajo o release branch

Crea tu propia rama de trabajo! Crea una nueva rama a partir de `master` que se llame como el nombre de tu usuario en el curso (este nombre de usuario se te facilitará en clase). Te recuerdo cómo:

```bash
git checkout -b <rb-usuario>
```

**Esta será tu *release branch* a partir de ahora.**

La evolución de tu solución final (si no estás trabajando en equipo) deberá estar apuntada por esta rama. Puedes utilizar todas las ramas que quieras, pero **no trabajes en la master** y asegúrate, si tienes otras ramas que forman parte de tu solución, de combinarlas con tu rama con el nombre de tu usuario.

**No modifiques** ningún fichero `README.md` ni `pom.xml`, ni ningún fichero de `src/test` en tu rama.


#### Crea tu rama de equipo (solo si se te indica en clase)

Crea una rama para tu equipo! Si se te indica en clase que puedes trabajar en grupo, utiliza esta rama para integrar todo el trabajo tuyo y de tus compañeros. En este caso, la evolución de tu solución final (la tuya y la de tu equipo, será la misma), será la apuntada por esta rama.

### Revisa periódicamente si se han producido actualizaciones en las especificaciones.

Cada vez que retomes tu trabajo asegúrate tener la última versión de las especificaciones. Para ello:

1. (**Sólo la primera vez**) Añade como repo remoto el repo del profesor desde el que has creado tu fork.

    `git remote add profesor <url-repoProfesor>`

2. (**Cada vez que retomes trabajo**) Revisa novedades y obtenlas del repo del profesor

    `git fetch profesor master`

3. (**Cada vez que haya novedades**) Mezcla estas novedades con tu *release branch*. Si has seguido las indicaciones de este README no deberían producirse conflictos. Si se produjesen adviértelo al profesor.

```bash
	# Asegúrate primero de estar en tu release branch
	git checkout rb-usuario
	
	# Después mézclate en tu rama actual las novedades
	git merge profesor/master
```

En el esquema de repositorios compartidos podría representarse así:

![Gif frame1](img/esquemaDeRepos-frame7.jpg)

De forma que si el alumno revisa sus repositorios remotos en su repo local obtendría:

```bash
# En el repositorio local del alumno
git remote -v

origin   git@bitbucket.org:eduxunta/edu-java-psp-u05-ejercicios-1920.git
profesor git@bitbucket.org:username/edu-java-psp-u05-ejercicios-1920.git
```

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
