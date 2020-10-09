# Jenkins Google Authentication

Se asume que está intalado el plugin para la autenticación en Jenkins con una Google Account.

## Prerequisitos

* Tener instalado [el plugin](https://plugins.jenkins.io/google-login/)
* Tener configurado el acceso mediante `https`


## Creación de una Google OAuth Client Key

Se debe acceder a la [Google Console Developers](https://console.developers.google.com). Una vez autenticado se accede a través del menú:

![Pantalla de creación de ID de Cliente de OAuth](img/jenkins-menuCrearIdOAuth.png)

* `Credenciales -> Crear Credenciales -> Id de cliente de OAuth`
* Se selecciona el tipo de Aplicación `Web`
* Completar los campos requeridos

En el nombre se indicará una forma de identificar la clave ID de OAuth generada. No es relevante para el funcionamiento de la Jenkins.

En orígenes de JavaScripts autorizados se indicará la URL principal de acceso Jenkins y en URIs de redirección autorizados se debe indicar la url anterior concatenado `/securityRealm/finishLogin` que es la página donde recibirá el control jenkins cuando retorne del formulario de login de Google.

Nota: En estos textInputs es necesario presionar enter confirmar la introducción de estar URLs.

![Pantalla de configuración de ID de Cliente de OAuth](img/jenkins-ConfiguracionIdOAuth.png)

## Configuración

Se accede mediante menú a `Administrar Jenkins -> Configuración Global de seguridad`. Debe figurar la opción en Seguridad de `Login with Google` (esta opción la posibilita la instalación del plugin).

![Pantallazo de las opciones de configuración](img/jenkins-loginWithGoogle.png)

* En `Client Id` se introduce el `Id de Cliente` de OAuth.
* En `Client Secret` se introduce el `Secreto de cliente` de OAuth.
* Y `Google Apps Domain` se puede dejar en blanco salvo que queramos limitar el login desde un dominio concreto de Google y no otros. Si queremos limitar el acceso sólo desde `iessanclemente.net` pondríamos este dominio y en el propio formulario de Login de Google ya no se permite el logueo desde otro.

## Referencias Externas

* [Jenkins Google Authentication](http://www.tothenew.com/blog/jenkins-google-authentication/)