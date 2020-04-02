# Consideraciones sobre Bitbucket

## Reciviendo los primeros permisos por parte de los alumnos

Cuando los alumnos dan acceso al instructor en bitbucket (a través de invitación indicando su email), este recibe una notificación vía email advirtiendo que un nuevo colaborador quiere compartir un repo con él. **Confirmar la invitación sólo es necesario en la primera colaboración**. Luego ya no se recibe (y menos mal!).

## Usar dos cuentas de bitbucket para organizarse mejor

Cuando te dan acceso a un repositorio (con cualquier tipo de permiso (`read`, `write`, `admin`), el repositorio figura como *"Your Work"* en tu cuenta de bitbucket.

Si 25 alumnos realizan esto con el mismo nombre de repositorio como se requiere. Al final **te encuentras con demasiados repositorios que "ensucian" y que ralentizan el acceso a los tus propios repositorio**s en los que sí trabajas.

Por ello, puede ser una buena idea crear **una cuenta sólo para interacturar con los alumnos** (yo la tengo con mi email `@iessanclemente.net`) y dejar la otra (yo la tengo con mi email `@edu.xunta.es`), donde tienes la licencia de docente, para tu trabajo.

Esto además tiene otra **gran ventaja de cara a la seguridad**. Tendrás dos mecanismos de autenticación diferenciados, dos contraseñas o claves si se entiende mejor así.

De esta forma, cuando utilicemos un [mecanismo de automatización para la corrección](Jenkins-00-ValidacionActividadesJenkins.md) o cualquier otra cosa, sólo expondremos la otra cuenta creada y no nuestra cuenta licenciada como docentes.

La cuenta para interactuar sólo con los alumnos (`@iessanclemente.net` en mi caso), se puede vaciar periódicamente incluso echando mano de la [API REST de Bitbucket](https://developer.atlassian.com/server/bitbucket/how-tos/command-line-rest/).

## Todos los repositorios (los tuyos como instructor) en la cuenta de equipo (en el Team)

Personalmente tengo los repos agrupados en *Projects en Bitbucket* por módulos o temática.

![Ilustración bitbucket-teamsAndProject](img/bitbucket-teamsAndProject.png)

Considero muy recomendable jugar con sufijos y prefijos en el nombre de los repos para organizarse mejor. Esto ayudará en la automatización de tareas.

Por tema educativo siembre utilizado el prefijo `edu`

`edu-<lenjuaje o tecnología>-<temática>`

Ejemplos:

```bash
edu-php-introphp
edu-java-psp-ud01-ejercicios
edu-apache2-configuración
```

## Licencia

Esta documentación es publicada bajo los términos de *GNU Free Documentation License Version 1.3*, lee el fichero [LICENSE](LICENSE) en este repositorio.
