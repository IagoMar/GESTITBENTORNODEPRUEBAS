import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/core/sharedModels/absence.dart';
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
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final faltas = viewModel.faltasFiltradas;
        final conteo = viewModel.conteoPorAsignatura;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Mi Registro de Faltas'),
            centerTitle: true,
          ),
          body: Column(
            children: [
              _buildFiltros(),
              const Divider(height: 1),
              if (conteo.isNotEmpty) ...[
                _buildRecuento(conteo: conteo),
                const Divider(height: 1),
              ],
              _buildLista(context: context, faltas: faltas),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFiltros() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          DropdownButton<String>(
            isExpanded: true,
            hint: const Text('Filtrar por Asignatura'),
            value: viewModel.asignaturaSel,
            items: [
              const DropdownMenuItem(value: null, child: Text('Todas las asignaturas')),
              ...viewModel.asignaturasDisponibles.map(
                (a) => DropdownMenuItem(value: a, child: Text(a, overflow: TextOverflow.ellipsis)),
              ),
            ],
            onChanged: (valor) => viewModel.actualizarAsignatura(valor: valor),
          ),
          Row(
            children: [
              Expanded(
                child: DropdownButton<int>(
                  isExpanded: true,
                  hint: const Text('Mes'),
                  value: viewModel.mesSel,
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Todos los meses')),
                    ...viewModel.mesesDisponibles.map(
                      (m) => DropdownMenuItem(value: m, child: Text(_mesesNombres[m - 1])),
                    ),
                  ],
                  onChanged: (valor) => viewModel.actualizarMes(valor: valor),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(
                    'Solo sin justificar',
                    style: TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                  value: viewModel.soloSinJustificar,
                  onChanged: (valor) => viewModel.toggleSoloSinJustificar(valor: valor ?? false),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecuento({required Map<String, int> conteo}) {
    return Container(
      width: double.infinity,
      color: Colors.grey.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recuento de faltas:',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey.shade700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            children: conteo.entries.map((e) {
              return Chip(
                backgroundColor: Colors.blue.shade100,
                side: BorderSide.none,
                label: Text('${e.key}: ${e.value}', style: const TextStyle(fontWeight: FontWeight.w500)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLista({
    required BuildContext context,
    required List<Absence> faltas,
  }) {
    if (faltas.isEmpty) {
      return const Expanded(
        child: Center(
          child: Text('No hay faltas con estos filtros.', style: TextStyle(fontSize: 16)),
        ),
      );
    }

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: faltas.length,
        itemBuilder: (context, i) {
          final f = faltas[i];
          final fechaFormateada = '${f.fecha.day}/${f.fecha.month}/${f.fecha.year}';

          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            child: ListTile(
              leading: Icon(
                f.justificada ? Icons.check_circle : Icons.cancel,
                color: f.justificada ? Colors.green : Colors.red,
                size: 36,
              ),
              title: Text(f.asignatura, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Fecha: $fechaFormateada'),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AbsenceDetailScreen(absence: f),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}