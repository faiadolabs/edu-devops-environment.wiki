# Primer paso. Crear test automatizados. Jenkinsfile

**[Lista de pasos](Jenkins-00-ValidacionActividadesJenkins.md#Partes)**

## Introducción y Objeto

* **El principal objeto es crear una forma de valicación de la actividad** (test automatizado) que Jenkins pueda llevar a cabo.

## Crear test Automatizados

Las tecnologías para ello son plantedas en el [apartado de 'Documentación a estudiar previamente'](Jenkins-00-ValidacionActividadesJenkins.md#Documentacion-a-estudiar-previamente).

Aquí hay dos escenarios:

* El proyecto a validar es un tipo de proyecto que Jenkins ya puede reconocer. Como por ejemplo un [*Maven Project*](https://maven.apache.org/guides/getting-started/maven-in-five-minutes.html).

* La validación del proyecto queremos definirla como un flujo de etapas o fases. Para ello, podemos definirlo en forma de [*pipeline*](https://jenkins.io/doc/book/pipeline/getting-started/)

En el primer escenario, p. e. basta con que tengamos un fichero `pom.xml` en el repositorio. En el segundo escenario tendríamos que escribir [el fichero de especificacion `Jenkinsfile`](https://jenkins.io/doc/book/pipeline/syntax/)


## Creación de una rama específica para el Test

Tanto para los ficheros de especificación (`Jenkinfile`) como para el código de test automatizado (p. e. JUnit) y por los motivos que ya se especificaron, se mantendrán en una rama distinta `test`.

De esta forma, cada vez que el alumno deposite un nuevo cambio en la rama *release branch* (la rama del alumno `rb-alumno`), Jenkins hará un checkout de este y un *merge* con la rama `test`. De esta forma, el alumno no tiene por qué conocer cómo se prueban sus actividades si el instructor no lo considera oportuno.

![Ilustración de Jenkins integrando](img/esquedaDeJenkinsIntegrandoTest.jpg)

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.