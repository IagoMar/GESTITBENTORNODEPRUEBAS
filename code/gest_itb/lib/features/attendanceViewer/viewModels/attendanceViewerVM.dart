import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/absence.dart';

class AttendanceViewerVM extends ChangeNotifier {
  final List<Absence> _todasLasFaltas;

  String? _asignaturaSel;
  int? _mesSel;
  bool _soloSinJustificar = false;

  AttendanceViewerVM({
    required List<Absence> todasLasFaltas,
  }) : _todasLasFaltas = todasLasFaltas;

  // Getters
  String? get asignaturaSel => _asignaturaSel;
  int? get mesSel => _mesSel;
  bool get soloSinJustificar => _soloSinJustificar;

  List<String> get asignaturasDisponibles =>
      _todasLasFaltas.map((f) => f.asignatura).toSet().toList();

  List<int> get mesesDisponibles =>
      _todasLasFaltas.map((f) => f.fecha.month).toSet().toList()..sort();

  List<Absence> get faltasFiltradas => _todasLasFaltas.where((f) {
        final coincideAsignatura = _asignaturaSel == null || f.asignatura == _asignaturaSel;
        final coincideMes = _mesSel == null || f.fecha.month == _mesSel;
        final coincideJustificada = !_soloSinJustificar || !f.justificada;
        return coincideAsignatura && coincideMes && coincideJustificada;
      }).toList();

  Map<String, int> get conteoPorAsignatura {
    final Map<String, int> conteo = {};
    for (final f in faltasFiltradas) {
      conteo[f.asignatura] = (conteo[f.asignatura] ?? 0) + 1;
    }
    return conteo;
  }

  void actualizarAsignatura({required String? valor}) {
    _asignaturaSel = valor;
    notifyListeners();
  }

  void actualizarMes({required int? valor}) {
    _mesSel = valor;
    notifyListeners();
  }

  void toggleSoloSinJustificar({required bool valor}) {
    _soloSinJustificar = valor;
    notifyListeners();
  }
}