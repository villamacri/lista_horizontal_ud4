# 📱 Guía Explicativa - Lista Horizontal de Actores en Flutter

## 📋 Índice
1. [Introducción](#introducción)
2. [Estructura del Proyecto](#estructura-del-proyecto)
3. [Código Explicado Paso a Paso](#código-explicado-paso-a-paso)
4. [Conceptos Clave de Flutter](#conceptos-clave-de-flutter)
5. [Cómo Ejecutar el Proyecto](#cómo-ejecutar-el-proyecto)
6. [Personalización](#personalización)

---

## 🎯 Introducción

Este proyecto implementa una **lista horizontal de actores iraníes** siguiendo el diseño proporcionado. La aplicación muestra:
- Una interfaz limpia y moderna
- Scroll horizontal para ver diferentes actores
- Imágenes con forma ovalada
- Barra de navegación inferior
- Diseño responsive

---

## 📁 Estructura del Proyecto

```
lista_horizontal_ud4/
├── lib/
│   └── main.dart          ← Todo el código está aquí
├── pubspec.yaml           ← Configuración y dependencias
└── GUIA_EXPLICATIVA.md    ← Este archivo
```

---

## 🔍 Código Explicado Paso a Paso

### 1️⃣ **Modelo de Datos (Clase Actor)**

```dart
class Actor {
  final String nombre;
  final String apellido;
  final String urlImagen;

  Actor({
    required this.nombre,
    required this.apellido,
    required this.urlImagen,
  });
}
```

**¿Qué hace?**
- Define la estructura de datos para un actor
- `final` significa que los valores no pueden cambiar después de asignarse
- `required` indica que estos parámetros son obligatorios

**Analogía:** Es como crear una ficha de información donde guardamos el nombre, apellido y foto de cada actor.

---

### 2️⃣ **Widget Principal (MyApp)**

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista Horizontal de Actores',
      debugShowCheckedModeBanner: false,  // Quita el banner "DEBUG"
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListaActoresScreen(),
    );
  }
}
```

**¿Qué hace?**
- `StatelessWidget`: Widget que NO cambia (sin estado interno)
- `MaterialApp`: Punto de entrada de la aplicación Flutter
- Define el tema y la pantalla inicial

**Analogía:** Es como la portada de un libro que define el título y el estilo general.

---

### 3️⃣ **Pantalla Principal (ListaActoresScreen)**

#### Creación de la Lista de Actores

```dart
final List<Actor> actores = [
  Actor(
    nombre: 'Golshifteh',
    apellido: 'Farahani',
    urlImagen: 'https://...',
  ),
  // ... más actores
];
```

**¿Qué hace?**
- Crea una lista con 5 actores iraníes
- Usa imágenes de internet (NetworkImage)
- `final` indica que la lista no cambiará

---

#### Estructura del Scaffold

```dart
return Scaffold(
  backgroundColor: Colors.grey[300],  // Fondo gris claro
  appBar: AppBar(...),                // Barra superior
  body: Center(...),                  // Contenido principal
  bottomNavigationBar: BottomNavigationBar(...), // Barra inferior
);
```

**¿Qué es Scaffold?**
- Es la estructura básica de una pantalla en Flutter
- Proporciona AppBar, Body, BottomNavigationBar, etc.

**Analogía:** Es como el esqueleto de una casa (paredes, techo, suelo).

---

#### Tarjeta Blanca Principal

```dart
Container(
  margin: const EdgeInsets.all(20),
  padding: const EdgeInsets.all(30),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(30),  // Bordes redondeados
  ),
  child: Column(...),
)
```

**¿Qué hace?**
- `Container`: Caja que puede contener otros widgets
- `margin`: Espacio exterior (separación del borde)
- `padding`: Espacio interior (separación del contenido)
- `BoxDecoration`: Estilos visuales (color, bordes)

---

### 4️⃣ **ListView Horizontal - El Corazón del Proyecto** ⭐

```dart
SizedBox(
  height: 350,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,  // ¡HORIZONTAL!
    itemCount: actores.length,
    itemBuilder: (context, index) {
      return _ActorCard(actor: actores[index]);
    },
  ),
)
```

**¿Qué hace cada parte?**

- **`SizedBox`**: Limita la altura de la lista
- **`ListView.builder`**: Crea una lista eficiente
  - Solo construye los elementos visibles en pantalla
  - Ahorra memoria con listas grandes
- **`scrollDirection: Axis.horizontal`**: **¡MUY IMPORTANTE!**
  - Por defecto, las listas son verticales
  - Esto la hace horizontal (scroll de izquierda a derecha)
- **`itemCount`**: Número total de elementos
- **`itemBuilder`**: Función que construye cada elemento
  - Se ejecuta para cada actor
  - `index` es la posición actual (0, 1, 2...)

**Analogía:** Es como un carrusel de fotos donde puedes deslizar horizontalmente.

---

### 5️⃣ **Tarjeta de Actor (_ActorCard)**

```dart
class _ActorCard extends StatelessWidget {
  final Actor actor;

  const _ActorCard({required this.actor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          // Imagen ovalada
          Container(
            width: 180,
            height: 260,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),  // Forma ovalada
              image: DecorationImage(
                image: NetworkImage(actor.urlImagen),
                fit: BoxFit.cover,  // Rellena todo el espacio
              ),
            ),
          ),
          const SizedBox(height: 15),
          // Nombre
          Text(
            actor.nombre,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Apellido
          Text(
            actor.apellido,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
```

**¿Qué hace?**
- Widget reutilizable para cada actor
- `Column`: Organiza widgets verticalmente
- `BorderRadius.circular(100)`: Crea la forma ovalada
- `NetworkImage`: Carga imágenes desde internet
- `BoxFit.cover`: La imagen cubre todo el espacio sin deformarse

---

### 6️⃣ **Barra de Navegación Inferior**

```dart
bottomNavigationBar: BottomNavigationBar(
  type: BottomNavigationBarType.fixed,
  selectedItemColor: Colors.black,
  unselectedItemColor: Colors.grey,
  currentIndex: 0,  // Pestaña activa (Home)
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    // ... más items
  ],
)
```

**¿Qué hace?**
- Crea la barra de navegación inferior
- `currentIndex: 0`: Indica que "Home" está seleccionado
- `BottomNavigationBarItem`: Cada botón de la barra

---

## 🎓 Conceptos Clave de Flutter

### 1. **Widgets**
Todo en Flutter es un widget. Hay dos tipos principales:
- **StatelessWidget**: No cambia (estático)
- **StatefulWidget**: Puede cambiar (dinámico)

### 2. **Hot Reload** 🔥
- Guarda el archivo (Ctrl+S)
- Los cambios se aplican instantáneamente
- No pierdes el estado de la app

### 3. **Layout Widgets**
- **Container**: Caja flexible con estilos
- **Column**: Organiza widgets verticalmente
- **Row**: Organiza widgets horizontalmente
- **ListView**: Lista con scroll
- **SizedBox**: Espacio fijo

### 4. **Propiedades Importantes**
- `margin`: Espacio exterior
- `padding`: Espacio interior
- `decoration`: Estilos visuales
- `child`: Un solo widget hijo
- `children`: Múltiples widgets hijos

### 5. **ScrollDirection**
```dart
// Vertical (por defecto)
ListView(scrollDirection: Axis.vertical)

// Horizontal (nuestro caso)
ListView(scrollDirection: Axis.horizontal)
```

---

## 🚀 Cómo Ejecutar el Proyecto

### Opción 1: Con Dispositivo Android/iOS
```bash
cd lista_horizontal_ud4
flutter run
```

### Opción 2: Con Chrome (Web)
```bash
flutter run -d chrome
```

### Opción 3: Desde VS Code
1. Abre el proyecto en VS Code
2. Presiona `F5` o clic en "Run > Start Debugging"
3. Selecciona el dispositivo

---

## 🎨 Personalización

### Cambiar los Colores

```dart
// En Scaffold
backgroundColor: Colors.blue[100],  // Cambia el fondo

// En Container
decoration: BoxDecoration(
  color: Colors.amber,  // Cambia color de la tarjeta
  borderRadius: BorderRadius.circular(20),  // Menos redondeado
)
```

### Agregar Más Actores

```dart
Actor(
  nombre: 'TuNombre',
  apellido: 'TuApellido',
  urlImagen: 'https://tu-imagen.jpg',
),
```

### Cambiar el Tamaño de las Imágenes

```dart
Container(
  width: 200,   // Era 180
  height: 300,  // Era 260
  // ...
)
```

### Hacer Scroll Vertical

```dart
ListView.builder(
  scrollDirection: Axis.vertical,  // Cambia a vertical
  // ...
)
```

---

## 🔧 Solución de Problemas Comunes

### Error: "Failed to load network image"
**Causa:** La URL de la imagen no es válida o no hay internet.
**Solución:** Verifica la URL o usa imágenes locales.

### Las imágenes no se ven
**Causa:** Permisos de internet no configurados.
**Solución:** 
- Android: Verifica `android/app/src/main/AndroidManifest.xml`
- iOS: Verifica `ios/Runner/Info.plist`

### ListView no hace scroll
**Causa:** No tiene restricción de altura.
**Solución:** Envuelve el ListView en un `SizedBox` con altura fija.

---

## 📚 Recursos Adicionales

- **Documentación oficial de ListView**: https://api.flutter.dev/flutter/widgets/ListView-class.html
- **Flutter Cookbook**: https://docs.flutter.dev/cookbook
- **Widgets Catalog**: https://docs.flutter.dev/development/ui/widgets

---

## ✅ Checklist de Conceptos Aprendidos

- [ ] Cómo crear un modelo de datos (`Actor`)
- [ ] Uso de `ListView.builder` para listas eficientes
- [ ] Scroll horizontal con `scrollDirection: Axis.horizontal`
- [ ] Cargar imágenes de internet con `NetworkImage`
- [ ] Crear formas ovaladas con `BorderRadius`
- [ ] Organizar widgets con `Column` y `Container`
- [ ] Agregar barra de navegación con `BottomNavigationBar`
- [ ] Aplicar estilos con `BoxDecoration` y `TextStyle`

---

## 🎉 ¡Felicidades!

Has creado tu primera aplicación Flutter con una lista horizontal. Ahora entiende los conceptos básicos:
- Widgets y su jerarquía
- Layouts (Column, Row, ListView)
- Estilos y decoraciones
- Manejo de imágenes

**Siguiente paso:** Intenta modificar el código, agrega funcionalidad al hacer clic en un actor, o crea tu propia lista personalizada.

---

**Fecha de creación:** 14 de enero de 2026
**Versión de Flutter:** Compatible con Flutter 3.x
**Autor:** Guía creada para el ejercicio de DI - UD4
