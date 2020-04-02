# Segundo paso. Registro en Bitbucket

**[Lista de pasos](Git-0-RecepcionActividadesGit.md#Pasos-para-crear-un-entorno-de-realización-de-actividades)**

## Por qué usar Bitbucket

En su momento, cuando empecé me planteé utilizar también GitHub, muy popular en su momento por ser el preferido por la comunidad que desarrolla código abierto. Sin embargo, **GitHub tenía una desventaja importante** que impedía mantener repositorios Git privados sin pagar una licencia de uso. En el contexto educativo puede interesar esta privacidad para sacar la tentación de ver o copiar el código de un compañero sin estrujarse antes la cabeza pensándolo. Esto de todas formas será más o menos inevitable, pero se basa en sacar la tentación en la medida de lo posible.

[Bitbucket](https://www.atlassian.com/es/software/bitbucket) lo desarrolla [Atlassian](https://www.atlassian.com/es) y esta empresa es todo un referente en lo que respecta al Proceso Software y su gestión. En su momento decidí utilizar su servicio por dos motivos:

* Da la **posibilidad de mantener repositorios privados** con una licencia de uso gratuíta e indefinida y permite colaborar en estos hasta cinco miembros. Ideal para *startUps* con licencia libre en el ámbito profesional.

* Da una **[licencia académica](https://www.atlassian.com/es/software/views/bitbucket-academic-license) a profesores** que utilicen este servicio permitiendo utilizar funciones más avanzadas como gestión por proyectos, grupos sin límites de personas entre otras.

El personal de Atlassian es muy agradable y efectivo en el soporte y la licencia académica que me dieron, nunca he tenido que renovarla. El sistema de acreditar mi condición docente fue también muy sencillo.

**Otra ventaja fundamental**, es que te evita tener una solución *on-premisse*, con lo que si contamos con la itinerancia entre centros, merece la pena tener una solución que te evite instalaciones cada nuevo curso.

## Registro del alumno en Bitbucket

Lo ideal en este punto es tener una cuenta de Google con un dominio asociado a ella y preconfigurado para el alumno. Por ejemplo, en el [IES San Clemente](https://www.iessanclemente.net) están en el programa [Google for Education](https://edu.google.com/intl/es-419/?modal_active=none). Disponen cuentas de correo-e para cada alumno con el mismo frontend de Gmail y tienen servicios asociados muy útiles como "Contactos de dominio", "Google Drive", "Meet", etc. Desde mi punto de vista es una decisión muy acertada ya que no sólo les dota de unas herramientas muy potentes, sino que ofrece una serie de servicios paralelos, como la *autenticación OAuth* para cualquier registro en servicio externo.

En definitiva, el registro en Bitbucket, gracias a Google, es tan sencillo como indicar que quieres loguearte con Google, utilizando la cuenta de dominio del centro educativo. **Las ventajas de este tipo de registro son**:

* La ventaja de este tipo de registro es que, **ya que tenemos los campos de información de cada alumno precargados**, ellos no tienen que dar ninguna información en un formulario de registro. Además, se evitan el establecimiento de *alias* o *apodos* que dificultan al instructor la identificación de cada alumno.

* Otra ventaja es que al utilizar *cuenta coorporativa* del centro educativo, se **evita tener que compartir**, entre compañeros o con el instructor, **información más personal** como el correo-e particular de cada alumno.

* Para los mecanismos de automatización que serán descritos más adelante, será **más fácil obtener la cuenta de cada alumno** gracias al directorio de contactos y ya no depende el instructor de cuándo se la facilite el alumno.

* **Evitamos tener una contraseña específica para el servicio de bitbucket** con lo que mejoraremos en materia de seguridad de las contraseñas y de esta cuenta. (Recuperar una contraseña, digamos hackeada, no dependería del centro).

Otra consideración que hay que hacer, es que el acceso a bitbucket desde terminal, por ejemplo para sincronizar un repo, no está establecida en el registro (porque al loguearse con Google no la establecemos). Ante esto 2 soluciones:

* La opción preferente es indicar a los alumnos que no hagan una identificación con contraseña sino que para mantener sincronizados sus repos lo hagan **a través de par de claves**. [*SSH-Keys*](https://confluence.atlassian.com/bitbucket/set-up-an-ssh-key-728138079.html)

* La otra opcióm es que, deslogueándose primero, intenten loguearse manifestando que han olvidado su contraseña. Ponen el correo-e de su cuenta y recibirán en él un enlace para **establecer una nueva contraseña** (aunque realmente no había establecida ninguna). Esta opción permite el logueo con OAuth o con contraseña según elija el alumno. Aunque no se recomienda la segunda por los motivos antes descritos.

## Creación de Grupos de alumnos e instructores

Antes mencionaba la posibilidad de crear una cuenta de bitbucket con licencia académica y aquí voy a describir su primera ventaja.

En una cuenta gratuita de bitbucket se van a poder establecer repositorios privados y poder invitar hasta 5 personas a participar en él (con diferentes roles). En la cuenta acedémica del profesor este límite a 5 desaparece por lo que permite tener todos los alumnos que queramos participando en un repositorio.

Además de esto, bitbucket (licencia académica) permitirá establecer roles por grupos. Una imagen vale más que mil palabras:

![Ilustración de grupos de alumnos y profesores con acceso a un repo](img/bitbucket-userAndGroupAccess.png)

En esta ilustración se puede ver para este repo en `Settings->User and group access` como se da acceso de escritura a dos grupos de alumnos, correspondientes a los módulos de los ciclos de DAW y ASIR; Y a un grupo de profesores. La ventaja de utilizar grupos de roles es evidente. Mucho más fácil su administración.

![Ilustración de todos los grupos creados](img/bitbucket-userGroups.png)

La creación de grupos es a discreccionalidad. Lo lógico sería crear un grupo por aula o sub grupos de estos (si es necesario). También se puede crear un grupo de profesores con un interés común sobre una materia.

Más adelante explicó cómo manejar la colaboración o las contribuciones en un repo y por qué, en el ejemplo de estas ilustraciones, se le otorga permisos de escritura a los alumnos.

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
