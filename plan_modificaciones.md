# Plan de Modificaciones - Auditoría de Código

Prioridad: Alta > Media > Baja
Estado inicial: pendiente

---

## 🔴 PRIORIDAD ALTA

### 1. Falta de persistencia de datos - Los gatos se pierden al cerrar la app
- **Archivo:** `lib/screens/home_screen.dart`
- **Línea:** 267 (`final List<Cat> _cats = [];`)
- **Descripción del problema:** La lista `_cats` existe solo en memoria. Al cerrar la app, todos los gatos creados se pierden porque no hay almacenamiento persistente.
- **Fix sugerido:**
  1. Agregar `sqflite` y `path` como dependencias en `pubspec.yaml`
  2. Crear `lib/services/database_service.dart` con:
     - Inicialización de BD (crear tabla `cats` con columnas: id, name, description, photoPath, rarity)
     - `insertCat(Cat)` → inserta y retorna el cat con id real
     - `getAllCats()` → retorna `List<Cat>`
     - `deleteCat(String id)` → elimina por id
  3. Refactor `HomeScreen._cats` para cargar desde BD en `initState()` usando `FutureBuilder` o carga asíncrona
  4. Persistir al crear (después de `_addCat()`) y eliminar gato
  5. Mantener el modelo `Cat` existente; convertir `Rarity` a/desde string para SQLite usando `Rarity.values.firstWhere((r) => r.name == rarityString)`
- **Estado:** `pendiente`

### 2. Uso inseguro de operador null assertion (!) en validación de formulario
- **Archivo:** `lib/screens/add_cat_screen.dart`
- **Línea:** 103 (`if (!_formKey.currentState!.validate()) return;`)
- **Descripción del problema:** El uso de `!` en `currentState` puede causar excepción si el widget está siendo disposed. Aunque es poco probable en este contexto, viola la regla de no usar `!` salvo cuando sea estrictamente seguro.
- **Fix sugerido:** Cambiar a `if (_formKey.currentState?.validate() ?? false)` para manejar el caso null de forma segura.
- **Estado:** `pendiente`

### 3. Uso de null assertion (!) en valor de rareza
- **Archivo:** `lib/screens/add_cat_screen.dart`
- **Línea:** 111 (`rarity: _rarity!,`)
- **Descripción del problema:** Aunque hay un check en línea 104 (`if (_rarity == null) return;`), el uso de `!` sigue siendo una práctica riesgosa.
- **Fix sugerido:** Extraer el valor a una variable local antes de crear el Cat: `final rarity = _rarity; if (rarity == null) return;` y luego usar `rarity: rarity,`
- **Estado:** `pendiente`

---

## 🟡 PRIORIDAD MEDIA

### 4. Hardcodeo de strings en labels de Rarity (aceptable pero mejorable)
- **Archivo:** `lib/models/cat.dart`
- **Línea:** 36-47 (switch en `RarityExtension.label`)
- **Descripción del problema:** Los labels "Common", "Uncommon", etc. están hardcoded. Si se requiere internacionalización o configuración dinámica, esto sería problemático.
- **Fix sugerido:** Para este proyecto es aceptable mantenerlo así ya que son valores fijos del dominio. Si se requiere i18n en el futuro, mover a un archivo de localización.
- **Estado:** `pendiente` (baja prioridad, actualmente compliant)

### 5. Falta de dispose de controllers en AddCatScreen
- **Archivo:** `lib/screens/add_cat_screen.dart`
- **Línea:** 87-92 (método `dispose()`)
- **Descripción del problema:** El método dispose está correctamente implementado para `_nameCtrl` y `_descCtrl`, pero debería verificarse que también se limpie cualquier estado de imagen si fuera necesario.
- **Fix sugerido:** Actualmente está correcto. Verificar que no haya fugas de memoria con archivos temporales de imagen.
- **Estado:** `pendiente` (revisión, probablemente compliant)

---

## 🟢 PRIORIDAD BAJA

### 6. Test widget desactualizado
- **Archivo:** `test/widget_test.dart`
- **Línea:** 410 (`expect(find.text('Form coming soon!'), findsOneWidget);`)
- **Descripción del problema:** El test espera un texto "Form coming soon!" que ya no existe porque el formulario fue implementado.
- **Fix sugerido:** Actualizar el test para verificar los campos reales del formulario (Name, Description, Rarity dropdown).
- **Estado:** `pendiente`

---

## ✅ SIN ACCIÓN REQUERIDA (Compliant)

### 1. Uso de ListView.builder en HomeScreen
- **Archivo:** `lib/screens/home_screen.dart`
- **Línea:** 309-327
- **Verificación:** ✅ Correcto - Usa `ListView.builder` en lugar de `Column` + `ListGenerate`

### 2. Navegación con resultado usando Navigator.push<Result>
- **Archivo:** `lib/screens/home_screen.dart` y `lib/screens/cat_detail_screen.dart`
- **Línea:** 270-276, 280-286, 213
- **Verificación:** ✅ Correcto - Usa `Navigator.push<Cat>` y `Navigator.push<String>` con null-check en lugar de `then()`

### 3. Validación de formulario con FormKey
- **Archivo:** `lib/screens/add_cat_screen.dart`
- **Línea:** 81, 103, 124
- **Verificación:** ✅ Correcto - Usa `GlobalKey<FormState>()` y valida con `_formKey.currentState.validate()`

### 4. Widget reutilizable RarityDropdown
- **Archivo:** `lib/widgets/rarity_dropdown.dart`
- **Línea:** 340-361
- **Verificación:** ✅ Correcto - Extrae lógica de dropdown a widget reutilizable, cumple DRY

### 5. Const constructors donde corresponde
- **Archivos:** Varios
- **Verificación:** ✅ Correcto - Widgets stateless usan `const` cuando es posible (ej. líneas 74, 192, 260, 344, 371)

### 6. Tema Material 3 configurado correctamente
- **Archivo:** `lib/main.dart`
- **Línea:** 378-382
- **Verificación:** ✅ Correcto - `ThemeData(colorSchemeSeed: Colors.orange, useMaterial3: true)`

### 7. ImagePicker integrado correctamente
- **Archivo:** `lib/screens/add_cat_screen.dart`
- **Línea:** 94-100
- **Verificación:** ✅ Correcto - Usa `ImagePicker` para seleccionar fotos de galería

---

## Resumen de acciones requeridas

| Prioridad | ID | Descripción | Archivo |
|-----------|----|-------------|---------|
| 🔴 Alta | 1 | Implementar persistencia SQLite | Múltiples |
| 🔴 Alta | 2 | Fix null assertion en form validation | add_cat_screen.dart |
| 🔴 Alta | 3 | Fix null assertion en rarity | add_cat_screen.dart |
| 🟡 Media | 4 | Revisar hardcodeo de labels (i18n futuro) | cat.dart |
| 🟢 Baja | 6 | Actualizar tests desactualizados | widget_test.dart |

---

## REGLAS DEL PROCESO PARA OPENCODE

1. `plan_modificaciones.md` es la guía — opencode lee este archivo e implementa los fixes uno por uno de mayor a menor prioridad
2. Después de cada fix, opencode ejecuta `flutter build apk --release` para verificar que compila
3. Al terminar todos los fixes, opencode ejecuta `flutter build apk --release && make combine`
4. opencode actualiza `doc.md` con historial de cambios (fecha, archivos, razón de cada fix)
5. opencode sube a GitHub con `make github msg="mensaje"`
