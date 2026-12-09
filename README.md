# DunkCoach

## ¿Qué es DunkCoach?

DunkCoach es una aplicación móvil desarrollada con Flutter para ayudar a los jugadores de básquetbol a registrar sus entrenamientos de tiro.

## ¿Por qué se desarrolló?

El objetivo es ofrecer una herramienta sencilla para llevar el control de los tiros encestados y fallados, conocer la efectividad de cada entrenamiento y consultar el historial de sesiones.

## Características principales

- Inicio de sesión y registro.
- Registro de tiros encestados y fallados.
- Cálculo automático de efectividad.
- Registro manual de resultados.
- Almacenamiento local de entrenamientos.
- Historial de sesiones.

## Requisitos

- Flutter SDK.
- Dart.
- Visual Studio Code.
- Git.
- Android Studio.

## Tecnologías utilizadas

- Flutter.
- Dart.
- SharedPreferences.
- Git y GitHub.
- GitHub Actions.

## Instalación

1. Clonar el repositorio.
2. Abrir la carpeta DunkCoach.
3. Ejecutar flutter pub get.
4. Ejecutar flutter run.

## Funcionamiento

El usuario puede comenzar un entrenamiento y registrar cada tiro como encestado o fallado. La aplicación calcula el total de tiros y el porcentaje de efectividad. Al guardar el entrenamiento, los resultados se almacenan localmente y pueden consultarse en el historial.

## Desarrollo

El proyecto se desarrolla utilizando Visual Studio Code y Flutter. El código fuente se encuentra dentro de la carpeta lib.

## Compilación

Android: flutter build apk --release

iOS: flutter build ios --release --no-codesign

Las compilaciones también se pueden realizar automáticamente mediante GitHub Actions.

## Autor

Proyecto académico: DunkCoach.
