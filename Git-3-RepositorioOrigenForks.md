# Tercer paso. Compartiendo repos con alumnos

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Compartiendo un repositorio para contribuciones

Este escenario casi siempre será conveniente tenerlo presente. Puede ser una colaboración en una actividad con unas especificaciones, o bien un repositorio con una serie de ejemplos para ejecutar, o bien una wiki que se vaya elaborando a lo largo del curso (una wiki con Markdown como esta). En cualquiera de los casos descritos, estaría bien que el alumno de una u otra manera pudiese sujerir un cambio o una ampliación. Podría suceder en las situaciones siguientes (descritas como ejemplos):

* **Mantenemos una wiki** con los materiales sintetizados que se van viendo a lo largo del curso. El principal contribuidor es el instructor o profesor. Sin embargo, este puede cometer errores como erratas, omisiones problemas de sintaxis. Estaría bien que el alumno, no sólo las pudiese corregir para él mismo, sino que también las corrija la documentación aportada para el beneficio de un grupo de alumnos.

* Tenemos un enunciado de una actividad, con sus interfaces, templates o cualquier fichero del que el alumno deba partir para realizar dicha actividad. Puede contener errores o erratas pero a veces también omisiones que no dejan claro como desempeñar la actividad. Las personas podemos interpretar un mismo problema de formas distintas y quizá haya que precisar más cosas en la especificación. Sería una forma en la que **el alumno también contribuye mejorando el enunciado de la actividad**.

* Tenemos la solución de una actividad en un repo. Quizá el alumno podría contribuir con una **solución alternativa** (quizá no en su integridad, sino de una pequeña parte o pequeño grupo de instrucciones que mejoraría). El alumno podría compartir esta derivación de la solución incluso para que forme parte de la solución principal.

* Tenemos un repositorio donde se plantea una actividad. El alumno podría contribuir (dadas las interfaces planteadas), con un **mecanismo de automatización de pruebas** (*xUnit*, *scripting*...), bien extendiendo las que ya existen, corrigiéndolas u optimizándolas o mejorando la cobertura de las propias pruebas.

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

Para entregar las actividades de cada alumno de forma privada, y que el alumno tenga la posibilidad de **compartirlas con el instructor**, tendrá que hacerlo a través de un **Fork** que se describirá en un paso posterior.