# Segundo paso. Poner en funcionamiento Jenkins y crear Jobs a partir de semillas DSL.

**[Lista de pasos](Jenkins-00-ValidacionActividadesJenkins.md#Partes)**

## Introducción y Objeto

* **Dejar operativo Jenkins** en un entorno que sea accesible tanto para alumnos como para instructor, a poder ser, con una disponibilidad de 24h al día.

* Manejar [el plugin DSL de Jenkins](https://plugins.jenkins.io/job-dsl/) para poder **generar y actualizar de forma automatizada y a través de un fichero plantilla, todos y cada uno de los Jobs** de los alumnos. 

## Poner en funcionamiento un Jenkins

Para hacer pruebas con Jenkins he construido una **imagen de docker** para poder levantarlo fácilmente en una máquina local para hacer pruebas. He "puenteado" la configuración inicial del sistema (o asistente de instalación) para que automáticamente se inice con un usuario predeterminado. Más información al respecto de cómo levantar Jenkins en este *modo demo* o *modo sandbox* en el [README del repo]((https://bitbucket.org/eduxunta/edu-devops-environment)).

El entorno por el que he optado para ofrecer como servicio Jenkins a los alumnos ha sido utilizar el [Computer Engine de Google Cloud](https://cloud.google.com/compute).

Con una Instancia de VM de tipo *g1-small* (shared vCPU, RAM 1,70Gb) me ha resultado suficiente. A veces a rozado el límite pero se puede ir tirando con ella. [El coste por mes ronda los 14€](https://cloud.google.com/products/calculator).

En esta instancia se instaló un docker daemon para levantar el Jenkins y [se configuró OAuth de Google](Jenkins-50-GoogleAuthentication.md) para que tanto instructor como alumnos puedan acceder con su cuenta de Google (la del dominio del IES en este caso).

## Utilizar el plugin DSL

El [plugin DSL de Jenkins](https://plugins.jenkins.io/job-dsl/) permite definir ficheros de especificación en texto plano para evitar tener que crear los jobs "a mano" utilizando la interfaz web gráfica.

**En un inicio**, y como no era asumible perder el tiempo en crear uno por uno los jobs de los alumnos, **se generaban los ficheros `XML`** que configuraban los jobs y se introducían directamente en la ruta `$JENKINS_HOME/jobs`. 

Sin embargo **esto tenía varios inconvenientes** y la complegidad aumentaba. Los scripts que hacían esto están documentados en el repo como obsoletos. Uno de los principales impedimentos era que si cometías un error o querías cambiar algo, era un follón. 

Con el plugin DSL puedes hacer esto, incluso actualizar si quieres cambiar algo en los jobs, con **un formato de especificación mucho más claro y limpio**, en el que incluso puedes **incorporar cualquier script scrito en Groovy**.

Para ello: 

1. Se guardan **en un repositorio los ficheros de especificación DSL**. [*Ejemplos de estos se encuentran el el repositorio*](https://bitbucket.org/eduxunta/edu-devops-environment/src/master/scripts/dsl/)
2. **Se crea un Job semilla** de otros Jobs (vinculando el repo y concretando el fichero dsl a tener en cuenta).
3. **Se ejecuta el Job semilla** tantas veces haga falta crear o actualizar.

![Ilustración vista Jobs semilla](img/jenkins-jobs-semilla.png)

**[ADVERTENCIA]** La ejecución de un fichero DSL requiere de aprobación en `Manage Jenkins` -> `In-process Script Approval`

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.