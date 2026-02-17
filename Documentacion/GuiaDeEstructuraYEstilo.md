# 📘 Guía de Estilo y Estructura - Equipo ITB

Este documento establece las normas obligatorias para el desarrollo en Dart dentro del proyecto. El objetivo es mantener un código legible, consistente y autodocumentado.

---

## 1. Definición y Llamada de Funciones

### 📜 El Estándar
Para garantizar que cualquier miembro del equipo entienda el propósito de los datos sin necesidad de navegar a la definición de la función, aplicaremos las siguientes reglas:

1. **Parámetros Nombrados Obligatorios:** Todos los parámetros de una función deben definirse entre llaves `{}`.
2. **Uso de `required`:** Se debe usar la palabra clave `required` para todos los argumentos esenciales.
3. **Valores por Defecto:** Si un parámetro no es esencial, se debe asignar un valor predeterminado en la firma.
4. **Tipado Explícito:** Es obligatorio declarar el tipo de retorno y el tipo de cada parámetro (evitar `dynamic`).

### 🚀 Ejemplo de Aplicación

```dart
// ✅ Así se escribe la función
void enviarMensaje({
  required String texto, 
  String firma = 'Enviado desde ITB',
}) {
  print('$texto - $firma');
}

void main() {
  // ✅ Así se usa (siempre con el nombre delante)
  enviarMensaje(texto: 'Hola equipo');
}
```

## 2. Variables y Constantes

### 📜 La Regla
Para mantener la seguridad de los datos y optimizar el rendimiento:

1. **Inmutabilidad por defecto:** Usa siempre `final` para variables que no van a cambiar su valor una vez asignadas.
2. **Constantes de compilación:** Usa `const` para valores que conoces antes de que el programa se ejecute (IDs fijos, URLs base, colores estáticos).
3. **Var solo si es necesario:** Usa `var` únicamente cuando el valor de la variable realmente necesite ser reasignado más adelante.
4. **Nombres descriptivos:** Usa `camelCase` para los nombres de las variables (ej. `nombreUsuario`, no `nombre_usuario`).

### 🚀 Ejemplo Básico

```dart
void main() {
  // ✅ Para valores que vienen de procesos o cálculos
  final fechaActual = DateTime.now(); 

  // ✅ Para valores fijos que nunca cambian
  const urlApi = '[https://api.itb.cat](https://api.itb.cat)';

  // ✅ Solo si el valor cambiará (ej. un contador)
  var puntos = 0;
  puntos = 10;
  
  print('Conectando a $urlApi en la fecha $fechaActual');
}

```
## 3. Clases y Constructores

### 📜 La Regla
Para que la creación de objetos sea limpia y coherente con nuestras funciones:

1. **Constructores Nombrados:** Todos los constructores deben usar parámetros entre llaves `{}`.
2. **Asignación Directa:** Usar el atajo `this.nombrePropiedad` en el constructor para asignar valores automáticamente.
3. **Constructores const** Si todas las propiedades de la clase son final, el constructor debe ser const. Esto mejora drásticamente el rendimiento en Flutter al evitar repintados innecesarios.
4. **Instanciación:** No es necesario usar la palabra clave `new` (está obsoleta en Dart).
5. **Privacidad** Si una propiedad o método es de uso interno de la clase, su nombre debe empezar por guion bajo _ (ej. _calcularMedia).
### 🚀 Ejemplo Básico 

```dart
class Estudiante {
  // ✅ Propiedades inmutables
  final String nombre;
  final int edad;
  final String curso;

  // ✅ Constructor limpio con parámetros nombrados y obligatorios
  Estudiante({
    required this.nombre,
    required this.edad,
    this.curso = '1º DAM', // Valor por defecto
  });
}

void main() {
  // ✅ Creación de objeto clara y legible
  final alumnoNuevo = Estudiante(
    nombre: 'Iago',
    edad: 19,
  );
  
  print('Alumno: ${alumnoNuevo.nombre}, Curso: ${alumnoNuevo.curso}');
}
````

## 4. Manejo de Nulos (Null Safety)

### 📜 La Regla
Para evitar el famoso error "null check on a null value":

1. **No al nulo por defecto:** No uses `?` a menos que sea estrictamente necesario que un dato pueda estar vacío.
2. **Uso del operador `?`:** Si un dato es opcional (como un apodo o una descripción), añade `?` al tipo (ej. `String?`).
3. **Valores de rescate (`??`):** Usa siempre el operador doble interrogación para dar un valor alternativo si algo es nulo.
4. **Evitar el "bang" operator (`!`):** Está prohibido usar `!` para forzar un valor nulo a no serlo, ya que puede cerrar la app de golpe.

### 🚀 Ejemplo Básico

```dart
void mostrarPerfil({required String nombre, String? apodo}) {
  // ✅ Usamos ?? para poner un valor si el apodo es null
  final nombreAMostrar = apodo ?? "Sin apodo";
  
  print('Usuario: $nombre ($nombreAMostrar)');
}

void main() {
  // Caso 1: Pasamos el apodo
  mostrarPerfil(nombre: 'Iago', apodo: 'Iagui');
  
  // Caso 2: No pasamos el apodo (será null internamente)
  mostrarPerfil(nombre: 'Marta');
}
````
## 5. Colecciones y Bucles

### 📜 La Regla
Para manipular datos de forma moderna y eficiente:

1. **Inmutabilidad en listas:** Usa `final` para declarar listas y evitar que la variable se reasigne a otra colección.
2. **Métodos funcionales:** Preferir `for (final item in lista) para iterar, y .map() o .where() solo para transformar o filtrar.
3. **Spread Operator (`...`):** Usar el operador de tres puntos para combinar listas de forma sencilla.
4. **Tipado de colecciones:** Declarar siempre qué contiene la lista usando diamantes (ej. `List<String>`).

### 🚀 Ejemplo Básico

```dart
void main() {
  // ✅ Lista tipada y final
  final List<String> tecnologias = ['Dart', 'Kotlin', 'Python'];

  // ✅ Añadir elementos de forma segura
  tecnologias.add('JavaScript');

  // ✅ Recorrer la lista de forma moderna (Arrow Syntax)
  tecnologias.forEach((tech) => print('Estudiando: $tech'));

  // ✅ Filtrar datos (como el 'filter' de Kotlin)
  final proximaTech = tecnologias.where((t) => t.startsWith('D'));
  
  print('Prioridad: ${proximaTech.first}');
}
```


### El Inspector (Análisis)

Muestra una lista de todos los errores y avisos de estilo en la terminal:
```bash
dart analyze
```

 ### El Reparador Automático

Arregla automáticamente el 80% de los avisos (añade const, cambia var por final, etc.):

```Bash
dart fix --apply
```
### El Limpiador de Formato
Aplica las sangrías y espacios oficiales de Google a todo el proyecto:

```Bash
dart format .
```

## 🚨🚨🚨🚨 RECUERDA QUE NO SEGUIR LAS NORMAS QUE SE DECLARAN EN ESTE DOCUMENTO PUEDE TRAER ERRORES EN EL CODIGO, DADO QUE LAS REGLAS QUE SE PIDEN CUMPLIR ESTAN DEFINIDAS EN EL ARCHIVO ```analysis_options.yaml```