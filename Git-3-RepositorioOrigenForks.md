# Tercer paso. Compartiendo repos con alumnos

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Compartiendo un repositorio para contribuciones. Diferentes usos

Este escenario casi siempre será conveniente tenerlo presente. Puede ser una colaboración en una actividad con unas especificaciones, o bien un repositorio con una serie de ejemplos para ejecutar, o bien una wiki que se vaya elaborando a lo largo del curso (una wiki con Markdown como esta). En cualquiera de los casos descritos, estaría bien que el alumno de una u otra manera pudiese sujerir un cambio o una ampliación. Podría suceder en las situaciones siguientes (descritas como ejemplos):

* **Mantenemos una wiki** con los materiales sintetizados que se van viendo a lo largo del curso. El principal contribuidor es el instructor o profesor. Sin embargo, este puede cometer errores como erratas, omisiones problemas de sintaxis. Estaría bien que el alumno, no sólo las pudiese corregir para él mismo, sino que también las corrija la documentación aportada para el beneficio de un grupo de alumnos.

* Tenemos un **enunciado de una actividad**, con sus interfaces, templates o cualquier fichero del que el alumno deba partir para realizar dicha actividad. Puede contener errores o erratas pero a veces también omisiones que no dejan claro como desempeñar la actividad. Las personas podemos interpretar un mismo problema de formas distintas y quizá haya que precisar más cosas en la especificación. Sería una forma en la que **el alumno también contribuye mejorando el enunciado de la actividad**.

* Tenemos la solución de una actividad en un repo. Quizá el alumno podría contribuir con una **solución alternativa** (quizá no en su integridad, sino de una pequeña parte o pequeño grupo de instrucciones que mejoraría). El alumno podría compartir esta derivación de la solución incluso para que forme parte de la solución principal.

* Tenemos un repositorio donde se plantea una actividad. El alumno podría contribuir (dadas las interfaces planteadas), con un **mecanismo de automatización de pruebas** (*xUnit*, *scripting*...), bien extendiendo las que ya existen, corrigiéndolas u optimizándolas o mejorando la cobertura de las propias pruebas.


## Compartiendo una Wiki o compartir un ejemplo de un proyecto de código

Es el caso más sencillo. Es una forma de compartir más ágilmente una documentación. Esto permite que sea un recurso *vivo* y que una vez compartido con los alumnos, pueda seguir actualizándose o modificándose. Al llevar un control de versiones, el alumno puede ver los cambios que se han hecho o los contenidos que se han adicionado.

Un ejemplo de una situación que podría darse.

> Comparto un PDF donde doy una serie de contenidos resumidos sobre algo a un alumno. Un material en definitiva. Lo comparto. Posteriormente me doy cuenta de que tengo un error en la documentación y quiero corregirlo o adicionar una nota aclaratoria. Primer problema: Los alumnos ya manejan la versión `v1` de ese documento y la `v2`. Puede que no se lleguen a enterar de la corrección y podrían estar trabajando/estudiando por una versión desactualizada o con errores o erratas.
> 
> Utizar una wiki en un SCM permitiría llevar un seguimiento de los cambios realizados en la documentación (no es nada nuevo, ya se hace en la documentación de proyectos software). Por otra parte permite compartir información parcial en un inicio e ir completándola. Igualmente se puede generar un pdf de toda la wiki escrita en markdown con un simple script que pueda ejecutar el alumno con la última versión de la documentación. También admite como se ha dicho contribuciones y correccioones por parte del alumno.

**Para realizar estas contribuciones sería útil tomar las siguientes medidas**:

1. **Dar siempre permiso de escritura** en los repos a los alumnos en función de grupos de roles ya descritos previamente.

2. **Proteger las ramas importantes**, las que están administradas por el instructor. Esto se hace en la configuración del propio repo en bitbucket: `Settings->Branch permissions`. Generalmente y en mi caso suelo proteger las ramas (nótese que contienen *expresiones regulares*): `master`, `solucion*`, `test*`. En resumen, los alumnos no van a poder avanzar estas ramas en el repo en bitbucket. Si quieren contribuir en ellas lo tendrán que hacer a través de un *pull request* que se describirá a continuación. Existen modelos de ramas o estrategias de ramificación con algunos *comportamientos especiales* en bitbucket pero no se ha refinado hasta el momento la praxis de ellas en el contexto académico.

3. **Establecer un revisor por defecto**. Para estar al tanto de las posibles contribuciones, es necesario que bitbucket notifique de forma evidente estas interacciones de los alumnos. Podemos solucionarlo estableciendo para cada repo al instructor como revisor por defecto de sus sugerencias que realizarán por *pull request*. Esto se hace en `Settings->Default reviewers`.


## Pull Request en el ámbito académico académico.

No difiere mucho en relación a un proyecto *Open Source* y describe las situaciones de cómo contribuir descritas previamente. Las contribuciones a un proyecto, sea de la naturaleza que sea, se realizan a través de un *pull request*. El siguiente [artículo de Atlassian](https://www.atlassian.com/es/git/tutorials/making-a-pull-request) realiza una explicación detallada de en qué consiste.

En resumidas cuentas no es una propiedad de Git sino más bien una extensión que se implemente en una capa de aplicación web. A lo que me refiero es que es posible crear un *pull request* a través de la Web de Bitbucket o a través de una API REST, pero no es una característica nativa del propio GIT, ni tampoco una característica exclusiva de Bitbucket (lo implementan también GitHub, GitLab, etc.)

Sintetizando muchísimo es una petición de *"inténgrate este cambio que te he puesto en esta rama en una rama que tú gestionas"*. O dicho de otra manera: *"Toma profesor, te dejo una sujerencia en esta rama para que consideres ponerla como la solución óptima al ejercicio"*.

En la siguiente ilustración se pueden ver diferentes *pull request* hechos por un alumno corrigiendo erratas en una wiki de un curso:

![Ilustración Pull Request de un alumno](img/bitbucket-samplePullRequestAlumno.png)

Nótese que en la ilustración aparece notificado estos *pull requests* porque **de forma predeterminada está asignado como "Reviewers" al instructor**, y al entrar en el panel de bitbucket, además de los repos con los que se está trabajando, en la sección *"Your work"* incluye los *pull requests*.


## Compartiendo repos para consignar actividades

Depositar unas especificaciones en un repositorio Git, para después compartirlas con los alumnos para que ellos entreguen sus soluciones en este repositorio no es la mejor idea si se quiere que esas soluciones sean privadas y no públicamente conocidas entre los alumnos. Git ni Bitbucket no provee mecanismos de impedir la lectura del contenido de ciertas ramas. Para ello tenemos los permisos de acceso al repositorio, pero si existe el permiso de lectura estará concedido **para todo lo que este contenga sin excepción**.

Para entregar las actividades de cada alumno de forma privada, y que el alumno tenga la posibilidad de **compartirlas con el instructor**, tendrá que hacerlo a través de un **Fork**. 

Según he ido probando y madurando la forma de hacer esto, actualmente tengo montado el sistema de la siguiente forma:

![Gif animado con el esquema general de repos sincronizados](img/esquemaDeRepos.gif)

El esquema anterior ilustra lo necesario para realizar la sincronización esta sincronización entre alumno-instructor.

### Repositorio local (ahí tendré todo centralizado)

Se trata del repositorio que tengo en mi ordenador de trabajo. El repositorio local puede ser uno o varios. Por ejemplo mi ordenador portátil, mi equipo en casa, o el equipo/s en los que suelo trabajar en el centro. Para simplificar el esquema, considero uno solo.

En este repo tendré (entre otras posibles cosas) una rama `master` para el enunciado, otra/s con mi/s solución/es al ejericicio  y otra con los test automatizados de prueba para el ejericio

![Gif frame1](img/esquemaDeRepos-frame1.jpg)

### Repositorio remoto (eduxunta)

Me refiero a el como *eduxunta* porque es mi username (de mi team) en bitbucket. Pero podemos referirnos a el de otra forma.

En él, tengo una copia de todo mi repo local, concretamente de los enunciados, tests, soluciones mías propuestas. Pero **NO de las soluciones de los alumnos**. Podríamos considerarlo como una copia de respaldo de mi repo local en bitbucket que también me permite la sincronización con otros repos locales (casa, trabajo...).

![Gif frame1](img/esquemaDeRepos-frame2.jpg)

### Repositorio remoto (iessanclemente). Mismo nombre que eduxunta con sufijo.

Me refiero a el como *iessanclemente* porque es mi username (de mi team) en bitbucket. Pero podemos referirnos a el de otra forma.

Este es el repositorio que comparto con los alumnos y NO el de *eduxunta*. Aquí puedo ir publicando a cuenta gotas lo que quiero con los alumnos. El primero, *eduxunta* contendrá todo (enunciado, soluciones, tests). El segundo, *iessanclemente*, puede que finalmente le deposite lo mismo que el primero pero iré dando primero el enunciado, segundo el test y por último mi solución. Haré el *PUSH* desde mi repositorio local según lo vaya necesitando.

Tomará el mismo nombre que el *eduxunta* pero le pondré un prefijo. Suelo utilizar el año en curso por ejemplo. `-1920`. Quedarían así sus URLs:

```bash
# Desde mi repo local:
git remote

eduxunta	git@bitbucket.org:eduxunta/edu-java-psp-u05-ejercicios.git 
curso1920	git@bitbucket.org:eduxunta/edu-java-psp-u05-ejercicios-1920.git
```

![Gif frame1](img/esquemaDeRepos-frame3.jpg)

### Forks de los alumnos

El alumno realizará un fork **a partir del repositorio 'iessanclemente'**.

![Gif frame1](img/esquemaDeRepos-frame4.jpg)

Y posteriormente **realizará un clone de su propio *fork* en su equipo de trabajo**. El equipo de trabajo podrá ser el de la propia aula (repositorio azul), pero también todos los repositorios de trabajo que quiera tener, como el de su propio ordenador personal (repositorio marrón):

![Gif frame1](img/esquemaDeRepos-frame5.jpg)

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
