
import 'package:gest_itb/core/sharedModels/Usuario';

class MenuViewModel {
  final Usuario usuario;

  MenuViewModel(this.usuario);

  bool esProfesor() {
    return usuario.esProfesor;
  }
}