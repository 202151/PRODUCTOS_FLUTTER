# 🔐 Sistema de Autenticación Flutter con Firebase

## ✨ Características

- ✅ Login con Email y Contraseña
- ✅ Registro de nuevos usuarios
- ✅ Autenticación con Google (Google Sign-In)
- ✅ Gestión de estado de autenticación dinámica
- ✅ UI/UX Premium con animaciones fluidas
- ✅ Splash Screen animado
- ✅ Pantalla de inicio personalizada
- ✅ Manejo de errores en español
- ✅ Diseño responsivo y moderno

## 🎨 Diseño UI/UX

El diseño implementado incluye:

- **Gradientes vibrantes**: Combinación de colores oscuros con acentos en rojo (#e94560) y naranja (#f39c12)
- **Glassmorphism**: Efectos de vidrio esmerilado en tarjetas y contenedores
- **Animaciones suaves**: Transiciones fade, scale y slide para mejorar la experiencia
- **Micro-interacciones**: Efectos hover y feedback visual en botones
- **Tipografía moderna**: Fuentes limpias y legibles con jerarquía clara
- **Sombras dinámicas**: Profundidad y dimensión en elementos importantes

## 📋 Requisitos Previos

1. Flutter SDK instalado
2. Firebase CLI instalado
3. Cuenta de Firebase
4. Android Studio o VS Code

## 🚀 Configuración

### 1. Configuración de Firebase

Ya tienes Firebase configurado en tu proyecto. Solo necesitas asegurarte de que:

- Email/Password esté habilitado en Firebase Authentication
- Google Sign-In esté habilitado en Firebase Authentication (✅ Ya lo tienes)

### 2. Configuración de Google Sign-In para Android

Para que Google Sign-In funcione en Android, necesitas agregar tu SHA-1 a Firebase:

#### Obtener SHA-1:

```bash
cd android
./gradlew signingReport
```

O en Windows:
```bash
cd android
gradlew signingReport
```

Copia el SHA-1 y agrégalo en:
Firebase Console → Project Settings → Your apps → Android app → Add fingerprint

### 3. Configuración de Google Sign-In para iOS

Edita `ios/Runner/Info.plist` y agrega:

```xml
<!-- Google Sign-In -->
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleTypeRole</key>
    <string>Editor</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>YOUR_REVERSED_CLIENT_ID</string>
    </array>
  </dict>
</array>
```

Encuentra tu REVERSED_CLIENT_ID en `ios/Runner/GoogleService-Info.plist`

## 🎯 Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la app
├── Views/
│   ├── AuthGate.dart           # Navegación dinámica basada en auth
│   ├── SplashScreen.dart       # Pantalla de carga inicial
│   ├── ViewData.dart           # (Existente)
│   └── ViewConvertir.dart      # (Existente)
├── screens/
│   ├── login_screen.dart       # Pantalla de login/registro
│   └── home_screen.dart        # Pantalla principal
└── services/
    └── auth_service.dart       # Servicio de autenticación
```

## 🔧 Instalación de Dependencias

```bash
flutter pub get
```

## ▶️ Ejecutar la Aplicación

```bash
flutter run
```

## 📱 Flujo de la Aplicación

1. **Splash Screen** (3 segundos)
   - Logo animado
   - Indicador de carga

2. **AuthGate** (Decisión dinámica)
   - Si usuario autenticado → Home Screen
   - Si no autenticado → Login Screen

3. **Login Screen**
   - Email y contraseña
   - Google Sign-In
   - Toggle entre Login/Registro

4. **Home Screen**
   - Perfil de usuario
   - Accesos rápidos
   - Estadísticas
   - Botón de cerrar sesión

## 🎨 Paleta de Colores

- **Fondo principal**: #1a1a2e, #16213e, #0f3460 (gradiente)
- **Acento principal**: #e94560 (rojo vibrante)
- **Acento secundario**: #f39c12 (naranja/dorado)
- **Texto**: #ffffff (blanco)
- **Elementos secundarios**: rgba(255,255,255,0.05) (glassmorphism)

## 🔐 Seguridad

- Las contraseñas deben tener al menos 6 caracteres
- Validación de formato de email
- Manejo de errores con mensajes en español
- Cierre de sesión seguro (limpia Google Sign-In y Firebase Auth)

## 🐛 Solución de Problemas

### Error: Google Sign-In no funciona

1. Verifica que Google Sign-In esté habilitado en Firebase Console
2. Asegúrate de haber agregado el SHA-1 correcto
3. Descarga nuevamente `google-services.json` y `GoogleService-Info.plist`

### Error: Firebase no inicializa

Verifica que `firebase_options.dart` esté correctamente configurado con:
```bash
flutterfire configure
```

## 📝 Notas

- El diseño está optimizado para dark mode
- Todas las animaciones son fluidas y optimizadas
- El código está documentado y es mantenible
- Sigue las mejores prácticas de Flutter y Firebase

## 🎓 Créditos

Diseñado con ❤️ por un experto en UI/UX
