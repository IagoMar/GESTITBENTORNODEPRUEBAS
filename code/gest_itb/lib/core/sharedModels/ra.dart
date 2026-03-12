class RA {
  final String id;
  final int numero;          
  final String descripcion;  
  final int? horasTotales;   

  RA({
    required this.id,
    required this.numero,
    required this.descripcion,
    this.horasTotales,
  });
}