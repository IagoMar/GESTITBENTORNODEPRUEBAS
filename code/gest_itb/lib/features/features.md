# 🏗️ Guía de Estructura por Funcionalidades (Features) - MVVM

Este directorio es el núcleo de **GestITB2.0**. Para asegurar que el sistema sea escalable, modular y fácil de mantener, seguimos el patrón de diseño **MVVM (Model-View-ViewModel)** organizado por características.

## 📂 Organización de Carpetas

Cada funcionalidad (ej. `attendance`, `ra_tracking`, `auth`) debe replicar la siguiente estructura interna:

```text
feature_name/
 ├── models/          # Entidades de datos específicas de la función
 ├── viewModels/     # Lógica de negocio y gestión de estado
 └── views/           # Interfaz de usuario (Screens y Widgets)
      ├── screens/    # Páginas completas (Vistas de Docente/Alumno)
      └── widgets/    # Componentes exclusivos de esta funcionalidad *OPCIONAL*
```

---

## 🧱 Capas del Patrón MVVM

### 1. Models (El "Qué")
Contiene las clases de datos basadas en nuestro Modelo Entidad-Relación.

- **Regla ITB:** Deben ser inmutables (`final`) y usar constructores `const` para optimizar el rendimiento, tal como exige nuestro `analysis_options.yaml`.
- **Local vs Global:** Si el modelo se usa en muchas partes (ej. `Alumno`), va en `lib/core/models/`. Si es específico (ej. `Falta`), se queda en la carpeta `models` de la feature.

### 2. ViewModels (El "Cómo")
Es el cerebro de la funcionalidad. Se encarga de procesar la lógica (ej. registrar una falta o calcular el progreso de una RA).

- **Regla ITB:** Es obligatorio el tipado explícito en todas las funciones y parámetros. Está prohibido el uso de `dynamic`.
- **Independencia:** No debe contener código de Flutter (Widgets). Debe ser Dart puro para facilitar las pruebas.

### 3. Views (El "Dónde")
Contiene la representación visual para los roles de Docente y Alumnado.

- **Screens:** Aquí se definen los flujos de usuario (ej. el Dashboard del profesor o el seguimiento de RAs del alumno).
- **Widgets:** Pequeñas piezas reutilizables solo dentro de esta funcionalidad.

---

## 🚨 Normas Obligatorias de Estilo (Sprint 3)

Para que el código pase el análisis de nuestro entorno de desarrollo en VS Code, todos los archivos dentro de `features/` deben cumplir:

1. **Parámetros Nombrados:** Todas las funciones y constructores deben usar llaves `{}` y `required` para datos esenciales.
2. **Inmutabilidad:** Usa `final` por defecto para variables que no cambien tras su asignación.
3. **Cero print():** No usar `print()` en el código final; el `analysis_options` lo marcará como advertencia.
4. **Nomenclatura:** Clases en `UpperCamelCase` y variables en `camelCase`.

---

## 🛠️ Comandos de Mantenimiento

Antes de realizar un Push a GitHub, es recomendable ejecutar estos comandos desde la raíz para asegurar que la estructura y el estilo son correctos:

- `dart analyze`: Revisa errores de estilo y lógica.
- `dart fix --apply`: Arregla automáticamente el 80% de los avisos (como añadir `const` faltantes).
- `dart format .`: Aplica el formato oficial de Google a todos los archivos.

---

_Este documento es propiedad del equipo de desarrollo de GestITB2.0 (DAM - ITB)._