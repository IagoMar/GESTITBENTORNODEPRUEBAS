// Funciones de ayuda y validadores.
extension StringExtension on String { // simplmente para poner en mayuscula la primera letra de un string.
  String capitalize() {
    if (this.isEmpty) return "";
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }
}