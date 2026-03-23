# 🤘 Wacken Vision Board - SwiftUI

Este proyecto es una aplicación de **Vision Board** desarrollada íntegramente en **SwiftUI**. La aplicación permite a los usuarios visualizar, organizar y personalizar sus metas personales, tomando como temática central el viaje al festival **Wacken Open Air** en Alemania. 

El proyecto demuestra el uso de componentes fundamentales de SwiftUI, el manejo de estados reactivos y la implementación de interfaces accesibles e interactivas.

---

## 🎥 Evidencia del Reto
Puedes visualizar el funcionamiento de la aplicación y la explicación técnica en el siguiente enlace:
👉 [**Ver video en YouTube**](https://youtu.be/Ygp8UglVe9g)

---

## 🛠️ Especificaciones Técnicas (Cumplimiento de Rúbrica)

La aplicación ha sido diseñada para cumplir con los estándares de evaluación de "Sobresaliente":

### 1. Organización con Stacks (VStack, HStack, ZStack)
Se implementó una arquitectura de vistas jerárquica y fluida:
* **ZStack**: Utilizado para las capas de fondo, permitiendo un gradiente oscuro que simula la estética del festival detrás del contenido.
* **VStack**: Estructura la disposición principal: encabezados, imagen hero y el panel de controles.
* **HStack**: Organiza de forma horizontal los iconos de las metas (Bandas, Camping y Holy Ground), optimizando el espacio visual.

### 2. Elementos Visuales y Modificadores
* **Text**: Títulos dinámicos que reaccionan a cambios de estado, utilizando modificadores de fuente de sistema, grosor (`.black`) y espaciado de caracteres.
* **Image**: Integración de imágenes de catálogo y **SF Symbols**. Se aplicaron modificadores críticos como `.resizable()`, `.scaledToFill()` y `.clipped()` para garantizar que la proporción visual sea perfecta.

### 3. Controles de Selección y @State
Se incluyeron **cuatro tipos de controles** para una interactividad completa, gestionados mediante variables de estado:
* **TextField**: Entrada de texto para personalizar el nombre del usuario en el tablero.
* **Picker**: Selector segmentado para elegir el escenario favorito del festival.
* **ColorPicker**: Permite al usuario definir el color temático de la interfaz en tiempo real.
* **Slider**: Control deslizante para ajustar la opacidad de la imagen, simulando la "intensidad del recuerdo".

### 4. Animación e Interactividad
La aplicación cuenta con una animación de **escala** en el título principal. Esta se dispara a través de un botón con lógica de toggle, utilizando el bloque `withAnimation` para crear una experiencia de usuario dinámica y motivadora.

### 5. Accesibilidad
Para cumplir con los estándares de inclusión, se añadieron modificadores `.accessibilityLabel()` en las imágenes y elementos interactivos, permitiendo que asistentes como **VoiceOver** describan correctamente el propósito de cada elemento a usuarios con discapacidad visual.

---

## 🚀 Instalación y Uso

1.  Clona este repositorio o descarga los archivos.
2.  Abre el archivo `.xcodeproj` en **Xcode 15** o superior.
3.  Asegúrate de que la imagen del festival esté agregada en el archivo `Assets.xcassets` con el nombre `wacken_foto`.
4.  Selecciona un simulador (ej. iPhone 15) y presiona `Cmd + R` para ejecutar.

---

**Autor:** Daniel Flores Ambrosio  
