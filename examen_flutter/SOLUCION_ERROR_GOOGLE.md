# 🔐 SOLUCIÓN: Error 401 invalid_client - Google Sign-In

## ❌ **Por qué sale este error:**

El error "Error 401: invalid_client" significa que:
- El CLIENT_ID no existe o es incorrecto
- El CLIENT_ID no está configurado para localhost
- No se ha configurado correctamente en Google Cloud Console

## ✅ **SOLUCIÓN PASO A PASO**

### **PASO 1: Ir a Google Cloud Console**

1. Abre tu navegador y ve a: 
   ```
   https://console.cloud.google.com/apis/credentials?project=country-6da2f
   ```

2. Deberías ver una pantalla como esta:
   - **API y servicios** → **Credenciales**

### **PASO 2: Buscar el Web Client ID**

En la sección **"IDs de cliente de OAuth 2.0"**, busca:

- ✅ Un cliente que diga **"Web client (auto created by Google Service)"**
- ✅ O crea uno nuevo si no existe

**Si NO existe el Web Client:**

1. Click en **"+ CREAR CREDENCIALES"**
2. Selecciona **"ID de cliente de OAuth"**
3. Tipo de aplicación: **"Aplicación web"**
4. Nombre: **"Web client (Flutter App)"**
5. Click en **"CREAR"**

### **PASO 3: Configurar Orígenes Autorizados**

Este es el paso MÁS IMPORTANTE:

1. Click en el **Web Client ID** que encontraste/creaste
2. En la sección **"Orígenes de JavaScript autorizados"**, agrega:

   ```
   http://localhost
   http://localhost:8080
   http://localhost:5000
   ```

3. En la sección **"URIs de redireccionamiento autorizados"**, agrega:

   ```
   http://localhost:8080/__/auth/handler
   ```

4. Click en **"GUARDAR"**

### **PASO 4: Copiar el CLIENT_ID**

1. En la lista de credenciales, copia el **Client ID** completo
2. Se verá algo así:
   ```
   797924955116-XXXXXXXXXXXXXXXXXXXXXXXX.apps.googleusercontent.com
   ```

### **PASO 5: Actualizar los Archivos**

Ahora tienes que actualizar 2 archivos con el CLIENT_ID que copiaste:

#### **A. Archivo: `web/index.html`**

Abre el archivo y en la línea 33, reemplaza el CLIENT_ID:

```html
<!-- Google Sign-In Client ID -->
<meta name="google-signin-client_id" content="PEGA_AQUI_TU_CLIENT_ID">
```

#### **B. Archivo: `lib/services/auth_service.dart`**

Abre el archivo y en las líneas 6-7, reemplaza el CLIENT_ID:

```dart
final GoogleSignIn _googleSignIn = GoogleSignIn(
  clientId: 'PEGA_AQUI_TU_CLIENT_ID',
);
```

### **PASO 6: Reiniciar la Aplicación**

1. Detén la aplicación actual (Ctrl + C en la terminal)
2. Ejecuta nuevamente:
   ```bash
   flutter run -d chrome --web-port=8080
   ```

3. Prueba el botón "Continuar con Google"

---

## 🎯 **Alternativa Rápida (Recomendada)**

Si no quieres configurar todo manualmente, puedo ayudarte con una solución más simple:

### **Opción A: Usar Firebase Authentication UI Web**

1. Ve a Firebase Console: 
   ```
   https://console.firebase.google.com/project/country-6da2f/authentication/providers
   ```

2. Click en **"Google"** en la lista de proveedores

3. Verifica que esté **Habilitado** ✅

4. En la sección **"Configuración del SDK de cliente web"**, encontrarás el **Client ID**

5. Copia ese Client ID y úsalo en los archivos

### **Opción B: Obtenerlo desde Firebase CLI**

Si tienes Firebase CLI instalado:

```bash
firebase apps:sdkconfig WEB
```

Esto te mostrará toda la configuración, incluyendo el Client ID.

---

## 📝 **Resumen de lo que necesitas:**

1. ✅ **Client ID correcto** desde Google Cloud Console
2. ✅ **Orígenes autorizados** configurados (localhost:8080)
3. ✅ **URI de redirección** configurado
4. ✅ **Actualizar archivos** (index.html y auth_service.dart)
5. ✅ **Reiniciar app**

---

## 🔍 **Cómo Verificar que Funciona:**

Después de hacer los cambios:

1. Abre la app en Chrome
2. Click en "Continuar con Google"
3. Deberías ver el popup de Google para seleccionar cuenta
4. Si funciona, verás la pantalla de HomeScreen
5. Si sigue fallando, revisa la consola del navegador (F12)

---

## ❓ **Si Sigues Teniendo Problemas:**

### Error: "redirect_uri_mismatch"
- Agrega `http://localhost:8080/__/auth/handler` a URIs de redirección

### Error: "origin_mismatch"
- Agrega `http://localhost:8080` a Orígenes autorizados

### Error: "invalid_client"
- El Client ID está mal copiado
- Verifica que sea el Client ID de tipo "Web application"

---

## 📞 **Ayuda Visual:**

Te voy a crear un navegador automatizado para que veas exactamente dónde hacer los cambios...
