# 🔧 Guía de Configuración de Google Sign-In

## ⚠️ IMPORTANTE: Configuración del CLIENT_ID

Para que Google Sign-In funcione correctamente en la web, necesitas obtener el CLIENT_ID correcto desde Firebase Console.

## 📋 Pasos para Obtener el CLIENT_ID

### 1. Ir a Firebase Console
Visita: https://console.firebase.google.com/project/country-6da2f/authentication/providers

### 2. Verificar que Google Sign-In esté habilitado
- En la sección de "Authentication"
- Click en "Sign-in method"
- Verifica que "Google" esté **Habilitado**

### 3. Obtener el Web Client ID

**Opción A: Desde Firebase Console**
1. Ve a **Project Settings** (⚙️ en la esquina superior izquierda)
2. Scroll hasta "Your apps"
3. Click en tu aplicación Web
4. Copia el **Web client ID**

**Opción B: Desde Google Cloud Console**
1. Ve a: https://console.cloud.google.com/apis/credentials?project=country-6da2f
2. Busca "OAuth 2.0 Client IDs"
3. Encuentra el Client ID que termina en `.apps.googleusercontent.com`
4. **Copia ese ID completo**

### 4. Actualizar los Archivos

#### A. Archivo `web/index.html`
Reemplaza `YOUR_CLIENT_ID` en la línea 33:

```html
<!-- Google Sign-In Client ID -->
<meta name="google-signin-client_id" content="TU_CLIENT_ID_AQUI.apps.googleusercontent.com">
```

#### B. Archivo `lib/services/auth_service.dart`
Reemplaza el clientId en la línea 6-7:

```dart
final GoogleSignIn _googleSignIn = GoogleSignIn(
  clientId: 'TU_CLIENT_ID_AQUI.apps.googleusercontent.com',
);
```

## 🔑 Formato del Client ID

El Client ID debería verse así:
```
797924955116-XXXXXXXXXXXXXXXXX.apps.googleusercontent.com
```

Donde:
- `797924955116` es tu Project Number
- `XXXXXXXXXXXXXXXXX` es una cadena única
- `.apps.googleusercontent.com` es el dominio

## 📝 Archivos Afectados

1. `web/index.html` - Línea 33
2. `lib/services/auth_service.dart` - Línea 6-7

## ✅ Verificación

Después de actualizar los archivos:

1. Reinicia la aplicación:
   ```bash
   flutter run -d chrome
   ```

2. Haz click en "Continuar con Google"

3. Deberías ver el popup de Google para seleccionar cuenta

4. Si funciona, ¡listo! 🎉

## ❌ Si Aún No Funciona

### Error: "ClientID not set"
- Verifica que el CLIENT_ID esté correctamente copiado
- Asegúrate de que no haya espacios al inicio o final
- El ID debe terminar en `.apps.googleusercontent.com`

### Error: "Invalid client"
- El CLIENT_ID es incorrecto
- Ve a Google Cloud Console y verifica el Client ID
- Asegúrate de usar el Client ID de tipo "Web application"

### Error: "Unauthorized domain"
- En Google Cloud Console, ve a tu OAuth Client ID
- Agrega `localhost` y tu dominio a "Authorized JavaScript origins"
- Agrega las URIs de redirección autorizadas

## 🌐 Configuración de Authorized Origins

En Google Cloud Console, asegúrate de agregar:

**Authorized JavaScript origins:**
- `http://localhost`
- `http://localhost:8080`
- Tu dominio de producción cuando lo tengas

**Authorized redirect URIs:**
- `http://localhost:8080/__/auth/handler`
- `https://country-6da2f.firebaseapp.com/__/auth/handler`

## 📱 Para Android/iOS

Si también quieres que funcione en móviles:

### Android:
1. Obtén el SHA-1:
   ```bash
   cd android
   gradlew signingReport
   ```
2. Agrega el SHA-1 en Firebase Console → Project Settings → Android app

### iOS:
1. Edita `ios/Runner/Info.plist`
2. Agrega el REVERSED_CLIENT_ID (lo encuentras en `GoogleService-Info.plist`)

## 🎯 CLIENT_ID Temporal

**NOTA:** He puesto un CLIENT_ID temporal en el código:
```
797924955116-kqkc6l5vqvqh0g8j9mjqvr0qu1jq8m7r.apps.googleusercontent.com
```

**Debes reemplazarlo con el CLIENT_ID real de tu proyecto.**

## 📞 Ayuda

Si sigues teniendo problemas:
1. Verifica que el proyecto de Firebase esté activo
2. Confirma que Google Sign-In esté habilitado
3. Revisa la consola del navegador para errores
4. Asegúrate de tener conexión a Internet
