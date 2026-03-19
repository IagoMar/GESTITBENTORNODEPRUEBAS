
# Routing

## Navigation Setup

For navigation, a file called `appRoutes.dart` is created.
There you define the names you will later refer to them, and then load them making like a link of some kind 

Para la navegacion se crea un fichero llamado `appRoutes.dart` dentro se definen los links de forma que luego cuando naveges solametne tengas que referirte a la pantalla como un nickname y no tengas que estar importando la pantalla directamente en cada screen/view, 

En appRoutes se crea una Clase llamada AppRouter, en ella se crea los nicknames para todas las pantallas.

en caso de necesitar pasar algo por navegacion se hace de la siguiente forma 

case AppRoutes.menu:
        final usuario = settings.arguments as Usuario; -> Esto seria el equivaletne a "rescatar" el elemento enviado por navegacion 
        return MaterialPageRoute(builder: (_) => MenuScreen(usuario: usuario));
