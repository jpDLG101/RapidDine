# RapidDine

RapidDine es una aplicación creada para el Swift Student Challenge 2024. La idea del proyecto fue diseñar una experiencia visual e interactiva para explorar cafeterías, presentar una propuesta de registro y simular un flujo de pedidos dentro de una app hecha completamente en SwiftUI.

## Descripción

La aplicación inicia con una introducción por pantallas tipo carrusel para presentar el concepto. Después lleva al usuario a un flujo principal donde puede iniciar sesión o registrarse, explorar cafeterías disponibles y navegar entre diferentes vistas relacionadas con el menú, el carrito y el proceso de pedido.

También incluye una sección para registrar un negocio de cafetería, pensada como una demostración de expansión futura de la plataforma.

## Características principales

- Introducción visual con varias pantallas informativas.
- Login y registro de usuario con validación básica.
- Persistencia local de datos de usuario.
- Vista principal con cafeterías disponibles.
- Módulos de menú, carrito, pago y generación de QR.
- Sección de registro de cafetería con confirmación.
- Uso de imágenes, colores personalizados y video para reforzar la experiencia.

## Tecnologías usadas

- Swift
- SwiftUI
- Swift Package Manager
- AVKit para reproducción de video
- Assets catalog para imágenes, colores e íconos
- JSON para cargar información de menús

## Estructura general del proyecto

- `Main.swift`: punto de entrada de la app.
- `TabViewIntro.swift`: flujo de introducción.
- `LogIn/`: pantallas y lógica de acceso y registro.
- `CafePA/` y `CafeAP/`: experiencias de cafetería y menús.
- `RegistroCafe/`: formulario y confirmación de registro.
- `Resources/`: imágenes, colores, video y archivos JSON.

## Sobre el proyecto

RapidDine fue pensado como una propuesta para el Swift Student Challenge 2024, combinando diseño, navegación por pestañas, formularios, persistencia local y recursos visuales para crear una experiencia clara y amigable para el usuario.

## Notas

Este proyecto está organizado como un paquete Swift con soporte para iOS. Si lo abres en VS Code, recuerda que algunas partes de la configuración siguen dependiendo del entorno de Apple/Xcode para funcionar al 100%.