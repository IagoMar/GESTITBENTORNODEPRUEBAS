import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/core/sharedModels/absence.dart';
import 'package:gest_itb/core/theme/app_colors.dart';
import '../../viewModels/attendanceViewerVM.dart';
import 'absenceDetailScreen.dart';

class AttendanceViewerScreen extends StatefulWidget {
  final Usuario usuario;
  const AttendanceViewerScreen({super.key, required this.usuario});

  @override
  State<AttendanceViewerScreen> createState() => _AttendanceViewerScreenState();
}

class _AttendanceViewerScreenState extends State<AttendanceViewerScreen> {
  static const List<String> _mesesNombres = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
  ];

  late final AttendanceViewerVM viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = AttendanceViewerVM(todasLasFaltas: widget.usuario.faltas);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final faltas = viewModel.faltasFiltradas;
        final conteo = viewModel.conteoPorAsignatura;

        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: AppBar(
            title: const Text('Asistencia', style: TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          body: Column(
            children: [
              // Panel de Filtros y Resumen
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    _buildResumenHeader(faltas.length, viewModel.soloSinJustificar),
                    _buildFiltrosModernos(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              
              // Lista de resultados
              Expanded(
                child: _buildLista(context: context, faltas: faltas),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildResumenHeader(int total, bool filtrado) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                filtrado ? 'Sin justificar' : 'Total faltas',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              Text(
                '$total',
                style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Icon(Icons.analytics_outlined, color: Colors.white24, size: 50),
        ],
      ),
    );
  }

  Widget _buildFiltrosModernos() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          // Selector de Asignatura
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: viewModel.asignaturaSel,
              hint: const Text("Todas las asignaturas"),
              items: [
                const DropdownMenuItem(value: null, child: Text("Todas las asignaturas")),
                ...viewModel.asignaturasDisponibles.map((a) => DropdownMenuItem(value: a, child: Text(a))),
              ],
              onChanged: (v) => viewModel.actualizarAsignatura(valor: v),
            ),
          ),
          const Divider(),
          Row(
            children: [
              // Selector de Mes
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    isExpanded: true,
                    value: viewModel.mesSel,
                    hint: const Text("Mes"),
                    items: [
                      const DropdownMenuItem(value: null, child: Text("Todo el año")),
                      ...viewModel.mesesDisponibles.map((m) => DropdownMenuItem(value: m, child: Text(_mesesNombres[m-1]))),
                    ],
                    onChanged: (v) => viewModel.actualizarMes(valor: v),
                  ),
                ),
              ),
              // Switch de Justificación
              const SizedBox(width: 8),
              FilterChip(
                label: const Text("Sin justificar", style: TextStyle(fontSize: 12)),
                selected: viewModel.soloSinJustificar,
                onSelected: (v) => viewModel.toggleSoloSinJustificar(valor: v),
                selectedColor: Colors.red.shade100,
                checkmarkColor: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLista({required BuildContext context, required List<Absence> faltas}) {
    if (faltas.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_turned_in_outlined, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text('No hay faltas registradas', style: TextStyle(color: Colors.grey, fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: faltas.length,
      itemBuilder: (context, i) {
        final f = faltas[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border(
              left: BorderSide(
                color: f.justificada ? Colors.green : Colors.red,
                width: 6,
              ),
            ),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(f.asignatura, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text('${f.fecha.day} ${_mesesNombres[f.fecha.month - 1]}. ${f.fecha.year}'),
                ],
              ),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: f.justificada ? Colors.green.shade50 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                f.justificada ? 'Justificada' : 'Pendiente',
                style: TextStyle(
                  color: f.justificada ? Colors.green.shade700 : Colors.red.shade700,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => AbsenceDetailScreen(absence: f))
            ),
          ),
        );
      },
    );
  }
}