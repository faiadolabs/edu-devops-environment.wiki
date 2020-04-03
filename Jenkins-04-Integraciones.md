# Integraciones

**[Lista de pasos](Jenkins-00-ValidacionActividadesJenkins.md#Partes)**

## Integrar con Bitbucket

Puede ser muy interesante que tan sólo con hacer un PUSH en el repositorio de Bitbucket, se desencadene la ejecución de un Job en Jennkins.

Para ello necesitamos el [Bitbucket plugin de Jenkins](https://plugins.jenkins.io/bitbucket/), y configurar un webhook en el repositorio en el que queramos habilitar esto.

![Ilustración de configurar en Bitbucket un Webhook](img/jenkins-bitbucket-integration.png)

## Jenkins Bot en Telegram

Telegram es una muy buena herramienta de comunicación y coordinación con los alumnos. Fundamentalmente destaco tres ventajas:

* **Privacidad**: No es necesario compartir datos personales con los alumnos como su teléfono móvil, email. En Telegram se puede establecer un alias público para mantener tus datos privados.

* **Multiplataforma**. Tiene un cliente que podemos ejecutar en nuestro entorno local de desarrollo, para Linux, MacOS y Windows.

* **Tiene Canales**. Que facilitan la subscripción avisos. El instructor/es puede escribir pero los alumnos no tienen posibilidad de contestar estos avisos.

* **Grupos de discusión conectados a los canales**: Se puede crear y moderar un grupo asociado al canal para que los alumnos pregunten o hablen entre sí. Todos los mensajes que se envíen al canal serán automáticamente reenviados al grupo. De esta forma, el alumno puede optar a subscribirse sólo al canal sin perderse "nada relevante" (porque no quiere interactuar en el grupo), o bien participar del grupo de discusión recibiendo igualmente los anuncios del canal.

En los módulos suelo crear un canal y un grupo de conversación moderado por el instructor, en el que sólo se tratan aspectos del curso. En el grupo de conversación meto al `JenkinsBot` un bot que creé para que Jenkins pueda comunicarse con los alumnos y forme parte del grupo de conversación. De esta forma, el Bot les cuenta a todos ellos quien va terminando sus actividades.

![Ilustración Jenkins Bot](img/jenkins-BotTelegram.gif)

Para integrar Jenkins con Telegram a través de un Bot tan sólo es necesario hacer esto:

1. **Introducir unas credenciales en el Key Store de Jenkins** (para que estean cifradas y no se muestren en los logs) ![](img/jenkins-credentials-Telegram.png).

2. **Ejecutar un simple script que haga una llamada a la API REST de Telegram**, indicando el token del Bot y el token del Grupo de Conversación junto con el mensaje que se quiera enviar.

```
shell('''
 	if [ -n "$PREVIOUS_SUCCESS_BUILD" ]; then
		echo "Sending Telegram. Primer build success"
	   	emoji="%F0%9F%91%8F"
	   	curl -X POST "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" -d "chat_id=$PSP_CHAT_ID&text=Bravo #$NOMBRE_AUTOR! He conseguido validar tu práctica satisfactoriamente! $emoji"
	else
		echo "No Sending Telegram. Ya hubo build success previos"
	fi
''')
```