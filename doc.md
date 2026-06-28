# Cat Collection — Documentación

## Arquitectura

App Flutter para Android. **Material 3** con tema anaranjado.
Flutter 3.44.4 • Dart 3.12.2

```
cat_collection_flutter/
├── pubspec.yaml
├── lib/
│   ├── main.dart                      # Entry point, theme
│   ├── models/
│   │   └── cat.dart                   # Cat + enum Rarity
│   ├── screens/
│   │   ├── home_screen.dart           # Lista + FAB + empty state
│   │   ├── add_cat_screen.dart        # Form: nombre, desc, foto, rareza
│   │   └── cat_detail_screen.dart     # Detalle + botón eliminar
│   └── widgets/
│       └── rarity_dropdown.dart       # Dropdown reutilizable
├── android/                   # Platform Android (API 35 target)
├── ios/                       # Platform iOS
├── test/
│   └── widget_test.dart
├── combined.txt               # Código consolidado
└── ...
```

## Reglas del Proceso

1. **doc.md primero**: antes de cualquier implementación o cambio, actualizar esta documentación.
2. **Makefile siempre**: después de cambios, ejecutar `make build` y `make combine`.
3. **Sin hardcodeo**: cero assumptions. Toda heurística debe ser configurable.
4. **Historial de cambios**: cada cambio agregarse a la cronología con fecha, archivo y razón.
5. **DRY + Reutilización**: toda lógica con representación única. No repetir código.

## Estado Actual

- Pantalla principal con lista de gatos y FAB (+) para añadir.
- Empty state con icono y texto cuando no hay gatos.
- Formulario de captura: nombre, descripción, foto (galería), rareza.
- Al tocar un gato → detalle con info completa + botón eliminar.
- Cat model con campos: id, name, description, photoPath, rarity.
- Raridades: Common, Uncommon, Rare, Epic, Legendary.
- **Persistencia SQLite**: los gatos se guardan al crearlos y se cargan al iniciar.

## Próximamente

- Cámara para fotos
- Editar gatos
- Categorías y tags
- Editar gatos

## GitHub

**https://github.com/JulianoJul/cat_collection_flutter**

## Build

compileSdk = 36 (requerido por plugins), targetSdk = 35 (Android 15).
APK release → `build/app/outputs/flutter-apk/app-release.apk`.

## Makefile

```bash
make get        # flutter pub get
make build      # flutter build apk --release
make run        # flutter run
make analyze    # flutter analyze
make test       # flutter test
make clean      # flutter clean + rm -f combined.txt
make apkg       # flutter build apk --release
make commit     # git add -A + git commit
make push       # git push
make github     # commit + push
make combine    # concatena todo el código en combined.txt
```

## Cambios Realizados

### 2026-06-28 — Persistencia SQLite + fixes de null safety + tests

| Archivo | Cambio | Razón |
|---------|--------|-------|
| `pubspec.yaml` | +sqflite, +path, +sqflite_common_ffi (dev) | Persistencia local de gatos |
| `lib/services/database_service.dart` | **Creado**: servicio SQLite con CRUD | Guardar/cargar/eliminar gatos |
| `lib/screens/home_screen.dart` | Carga desde BD en initState, persiste al crear/eliminar | Los gatos ahora persisten |
| `lib/screens/add_cat_screen.dart` | Fix null assertions (currentState!, _rarity!) | Seguridad de null safety |
| `test/widget_test.dart` | Tests actualizados con sqflite_common_ffi | Tests pasan con BD real |
| `plan_modificaciones.md` | **Creado**: plan de auditoría | Guía para implementar fixes |

### 2026-06-28 — Add Cat form + Cat detail screen (16:43hs)

| Archivo | Cambio | Razón |
|---------|--------|-------|
| `pubspec.yaml` | +image_picker | Seleccionar fotos de galería |
| `lib/models/cat.dart` | +description, +rarity | Nuevos campos del formulario |
| `lib/screens/home_screen.dart` | Lista real con navegación a detalle | Mostrar gatos + ir a detalle |
| `lib/screens/add_cat_screen.dart` | **Creado**: formulario completo | Capturar nombre, desc, foto, rareza |
| `lib/screens/cat_detail_screen.dart` | **Creado**: detalle + eliminar | Ver info y borrar gato |
| `lib/widgets/rarity_dropdown.dart` | **Creado**: dropdown reutilizable | DRY: selector de rareza |

### 2026-06-28 — Migración Rust → Flutter

| Archivo | Cambio | Razón |
|---------|--------|-------|
| Todo el proyecto | Migración de Rust/egui a Flutter/Dart | Nueva app Android de colección de gatos |
| `.gitignore` | Ignora .dart_tool/, build/, .flutter-plugins | Flutter project standard |
| `Makefile` | Comandos flutter en vez de cargo | Build system para Flutter |
| `doc.md` | Documentación actualizada | Refleja nuevo proyecto |
| `prompt` | Contexto actualizado | Refleja nuevo proyecto |
| `pubspec.yaml` | Dependencias Flutter + flutter_lints | Proyecto Flutter standard |
| `lib/main.dart` | Entry point con tema Material 3 naranja | Punto de entrada de la app |
| `lib/models/cat.dart` | Modelo Cat con campos básicos | Modelo de datos |
| `lib/screens/home_screen.dart` | Home screen con lista + FAB | UI principal |
| `analysis_options.yaml` | Lints prefer_const, avoid_print | Calidad de código |
