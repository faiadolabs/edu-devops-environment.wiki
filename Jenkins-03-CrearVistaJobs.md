# Tercer paso. Crear vistas de Jobs y permisos

**[Lista de pasos](Jenkins-00-ValidacionActividadesJenkins.md#Partes)**

## Introducción y Objeto

* Agrupar todas las prácticas de un grupo de alumnos que realizan un curso.
* Dar acceso a que vean los Jobs (no los editen ni los elimnen).
* Dar acceso a que cuando quieran puedan lanzar una ejecución de sus Jobs (e incluso el de sus compañeros)

## Crear Vistas y Jobs

En Jenkins se pueden crear Vistas para hacer agrupaciones de Jobs. Para la organización mejor del curso, se va a crear una nueva vista por cada actividad en la que van a salir todos los Jobs de validación de la actividad.

De esta forma, los alumnos podrán ver tanto la validación de su práctica como la de sus compañeros. Pudiendo ver una evaliación continuada dentro del contexto del curso, y ver cómo va en relación al resto de compañeros.

![Ilustración Vista de una actividad](img/jenkins-Actividad-vista.png)

Es importante el nombrado de los jobs (a través de prefijos o sufijos) para utilizar expresiones regulares y que sea más fácil la agregación de jobs que compartan alguna particularidad:

![Ilustración Vista con expresiones regulares](img/jenkins-Actividad-addEditVistaActividad.png)

## Manejar roles y permisos

En lugar de utilizar roles genéricos. Se vio más conveniente utilizar roles por item o lo que es lo mismo roles a nivel de jobs. De esta forma se puede decidir cuándo un alumno puede ver o no la validación de una determinada actividad. También se utilizan expresiones regulares para ello.

Para cada actividad se crea un nuevo Rol utilizando una expresión regular:

![Ilustración Manejar roles](img/jenkins-Actividad-manageRolesActividades.png)

Para cada actividad se otorgan los permisos concretos:

![Ilustración asignar roles](img/jenkins-Actividad-asignarRolesActividades.png)

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.