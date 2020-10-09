# Sexto paso. Archivo de las soluciones de los alumnos

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

Sería razonable pensar que los repositorios se vayan a seguir evolucionando y utilizando en cursos próximos. Para evitar duplicidades y ya que estamos acostumbrados a manejar sistemas de control de versiones, voy a dar una idea de cómo archivar las soluciones de los alumnos para tener el repositorio *"limpio"* para un próximo curso.

## Objetivos

* Guardar todas las soluciones y ejercicios práctivos durante al menos 1 año como marca la norma.
* Consultar y recuperar ágilmente buenas soluciones a ejercicios planteados por parte del instructor o incluso por parte de otros alumnos.
* Descartar repositorios remotos en el repositorio de trabajo del instructor sin que ello suponga pérdida de información.
* Descartar ramas de trabajo de alumnos pasados sin que ello suponga pérdida de información.

## Sincronización del repositorio local del instructor en un repo local de 'archivo'

Como se puede ver en el siguiente esquema, realicé un script ('[edu-git-archive](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/edu-scripts/edu-git-archive)'), que simplemente archiva de una forma recuperable las ramas de los alumnos de un curso cuando este finalice.

![Gif frame1](img/esquemaDeRepos-frame9.jpg)

Los pasos que debo realizar si quiero archivar las soliciones y dejar el repositorio *limpio* para un próximo curso son:

1. Reliza una **última sincronización** de cada uno de los repositorios remotos (en bitbucket) de los alumnos. (`edu-git-archive`)
2. **Actualiza la rama local de cada alumno** en el repositorio del instructor.  (`edu-git-archive`)
3. Realiza un ***PUSH*** de estar ramas (antecediéndole un prefijo) **a un repo común** de archivo (común con respecto a otros cursos).  (`edu-git-archive`)
4. Finalmente **realiza un eliminado de remotos y de ramas locales** de alumnos.  (`edu-git-remote-delAlumnos` y `edu-git-branch-delLocalBranchAlumnos`)


### Para que este script funcione antes debo realizar los siguientes pasos.

```bash
#............................
# Estando en la raiz del repo
#............................

# Se crea si no existe la carpeta archive un nivel por debajo
mkdir -p ../archive

# Inicializo un repo bare con el mismo nombre en la carpeta archive
git init --bare ../archive/${PWD##*/}.git

# Añado este nuevo repo como remoto con nombre archive
git remote add archive ../archive/${PWD##*/}
```

### Debe quedar algo así si ejecuto:

```bash
git remote -v | grep archive

archive	../archive/edu-java-psp-u03-ejercicios (fetch)
archive	../archive/edu-java-psp-u03-ejercicios (push)
```

### Cada vez que decida archivar, ejecuto el script de archivo:

```bash
#............................
# Estando en la raiz del repo
#............................

edu-git-archive

Switched to branch 'SCL1920-rb-alumno1'
Your branch is up to date with 'SCL1920-alumno1/rb-alumno1'.
git merge SCL1920-alumno1/rb-alumno1
Already up to date.
[ARCHIVED]	git push archive SCL1920-rb-alumno1

Switched to branch 'SCL1920-rb-alumno2'
Your branch is up to date with 'SCL1920-alumno2/rb-alumno2'.
git merge SCL1920-alumno2/rb-alumno2
Already up to date.
[ARCHIVED]	git push archive SCL1920-rb-alumno2

...

```

### Si decido eliminar ya los repos remotos de los alumnos:

**Cuidado** que esta acción es irreversible si ya no se dispone de acceso a los repos de los alumnos.

```bash
#............................
# Estando en la raiz del repo
#............................

edu-git-remote-delAlumnos 

[Borrando...] remoto: SCL1920-alumno1 
[Borrando...] remoto: SCL1920-alumno2
...
[Borrando...] remoto: SCL1920-alumnoN 
```

### Si decido eliminar ya mis ramas locales de las soluciones de los alumnos:

**Cuidado** que esta acción es irreversible si ya no se dispone de acceso a los repos de los alumnos.

```bash
#............................
# Estando en la raiz del repo
#............................

edu-git-branch-delLocalBranchAlumnos 

[DELETED]	git branch -D SCL1920-rb-alumno1
[DELETED]	git branch -D SCL1920-rb-alumno2
...
[DELETED]	git branch -D SCL1920-rb-alumnoN
```

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
