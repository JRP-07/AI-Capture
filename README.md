# AI-Capture

[English](README.en.md)

AI-Capture toma una captura de la pantalla, la envía a una IA y muestra la respuesta en una notificación.
No abre una ventana ni cambia el foco de la aplicación que estás usando.

Útil para entender un error en la terminal, resumir lo que hay en pantalla o responder una pregunta que tienes delante.

## Cómo funciona

1. Pulsas tu atajo (por ejemplo `Ctrl+Alt+C`).
2. Aparece una notificación "Analizando…".
3. Esa notificación cambia por la respuesta de la IA.

La captura se guarda en `Capturas`. La respuesta se añade al registro.

## Elige una opción

| Sistema | Comando | IA | Requisitos |
|---|---|---|---|
| Linux | `captura` | Claude | [Claude Code](https://claude.com/claude-code) instalado y con sesión iniciada |
| Linux | `captura-api` | Gemini, con OpenRouter como respaldo | Clave de Gemini gratuita |
| Windows 10 y 11 | `captura-api.ps1` | Gemini, con OpenRouter como respaldo | Clave de Gemini gratuita |

Ya usas Claude Code: elige `captura`.
No lo usas: elige `captura-api` en Linux o `captura-api.ps1` en Windows.

## Linux

### Requisitos

- `bash`, `python3`, `notify-send` y `systemd`
- Una herramienta de captura disponible:

  | Herramienta | Escritorio |
  |---|---|
  | `cosmic-screenshot` | COSMIC (Pop!_OS) |
  | `gnome-screenshot` | GNOME |
  | `spectacle` | KDE Plasma |
  | `grim` | Sway, Hyprland y otros entornos wlroots |
  | `scrot` | X11 |

### Instalar

```bash
git clone https://github.com/JRP-07/AI-Capture.git
cd AI-Capture
```

Elige y ejecuta el instalador que necesitas:

```bash
./install-captura.sh
```

O, para usar Gemini:

```bash
./install-captura-api.sh
```

Cada instalador copia solo su comando a `~/.local/bin` y avisa si esa carpeta no está en tu `PATH`.
No instalan paquetes ni guardan claves de API.

### Configurar `captura` con Claude

No necesitas configurar una clave.
Comprueba que Claude Code funciona:

```bash
claude -p "hola"
```

Si Claude Code pide iniciar sesión, termina el inicio de sesión antes de continuar.

### Configurar `captura-api` con Gemini

1. Crea una clave en <https://aistudio.google.com/apikey>.
2. Guarda la clave:

   ```bash
   mkdir -p ~/.config/captura
   echo "TU_CLAVE_GEMINI" > ~/.config/captura/gemini_key
   chmod 600 ~/.config/captura/gemini_key
   ```

Puedes guardar varias claves en `gemini_key`, una por línea.
La primera es la principal. Las demás se usan si la anterior falla.

También puedes usar variables de entorno:

```bash
export GEMINI_API_KEY="TU_CLAVE_GEMINI"
export OPENROUTER_API_KEY="TU_CLAVE_OPENROUTER"
```

OpenRouter es opcional. Solo se usa si todas las claves de Gemini fallan.

### Probar Linux

Antes de crear el atajo, ejecuta:

```bash
captura
```

o:

```bash
captura-api
```

La respuesta debe aparecer como notificación y también en el terminal.

### Crear el atajo en Linux

Crea un atajo personalizado con el comando `captura` o `captura-api`.
Si el escritorio no encuentra el comando, usa `/home/<usuario>/.local/bin/captura`.

Instrucciones según el entorno:

- **COSMIC:** Configuración → Teclado → Atajos de teclado → Atajos personalizados.
- **GNOME:** Configuración → Teclado → Ver y personalizar atajos → Atajos personalizados.
- **KDE Plasma:** Preferencias del sistema → Teclado → Atajos → Añadir nuevo → Orden o script.
- **Sway:** añade `bindsym $mod+Shift+c exec captura`.
- **Hyprland:** añade `bind = SUPER SHIFT, C, exec, captura`.

## Windows

### Crear una clave de Gemini

Crea una clave en <https://aistudio.google.com/apikey> con tu cuenta de Google.

### Descargar

1. Abre <https://github.com/JRP-07/AI-Capture>.
2. Pulsa **Code → Download ZIP**.
3. Descomprime el ZIP.
4. Copia `windows\captura.vbs` y `windows\captura-api.ps1` a una carpeta fija, por ejemplo `C:\Users\<usuario>\AI-Capture\`.
5. Mantén ambos archivos juntos.

### Guardar la clave

Abre **PowerShell** y ejecuta:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\captura"
Set-Content "$env:USERPROFILE\.config\captura\gemini_key" "TU_CLAVE_GEMINI" -NoNewline
```

Puedes guardar varias claves, una por línea.
Para usar OpenRouter, guarda una clave en `$env:USERPROFILE\.config\captura\openrouter_key`.

### Crear el acceso directo

1. Haz clic derecho en el Escritorio → **Nuevo → Acceso directo**.
2. Como ubicación, usa:

   ```text
   wscript.exe "C:\Users\<usuario>\AI-Capture\captura.vbs"
   ```

3. Asigna un nombre, por ejemplo `AI-Capture`.
4. Haz clic derecho en el acceso directo → **Propiedades**.
5. En **Tecla de método abreviado**, pulsa `Ctrl+Alt+C` y acepta.

El atajo solo funciona si el acceso directo está en el Escritorio o en el menú Inicio.

### Probar Windows

Pulsa el atajo.
Debe aparecer "Analizando…" y después la respuesta.
No debe abrirse ninguna ventana.

## Uso

- Pulsa el atajo mientras la información que quieres analizar está visible.
- AI-Capture captura toda la pantalla.
- En Windows también captura todos los monitores.
- La respuesta aparece en una notificación.
- En Linux también se guarda en el registro.

Para cambiar la pregunta, usa `PROMPT`:

```bash
PROMPT="Traduce al inglés el texto de la pantalla" captura
```

Puedes crear varios atajos con preguntas distintas.

## Configuración

| Variable | Versión | Por defecto | Qué hace |
|---|---|---|---|
| `PROMPT` | Todas | Resume lo visible, explica errores y responde preguntas | Cambia la pregunta enviada a la IA |
| `MODELO` | `captura` | `opus` | Elige `opus`, `sonnet` o `haiku` |
| `ESFUERZO` | `captura` | `low` | Elige `low`, `medium` o `high` |
| `MODELO` | `captura-api` en Linux | `gemini-2.5-flash` | Cambia el modelo de Gemini |
| `MODELO` | Windows | `gemini-flash-latest` | Cambia el modelo de Gemini |
| `MODELO_OR` | `captura-api` y Windows | `google/gemma-3-27b-it:free` | Cambia el modelo de respaldo de OpenRouter |

En Windows, abre:

**Configuración → Sistema → Información → Configuración avanzada del sistema → Variables de entorno**

Para cambiar el prompt de Windows, editar `captura-api.ps1` es más seguro que crear `PROMPT`.
En Windows, `PROMPT` también puede alterar la apariencia del terminal `cmd`.

## Dónde quedan los archivos

| | Linux | Windows |
|---|---|---|
| Capturas | `~/Imágenes/Capturas` | `Capturas` dentro de la carpeta Imágenes |
| Registro | `/tmp/captura.log` | `%TEMP%\captura.log` |
| Claves | `~/.config/captura/` | `%USERPROFILE%\.config\captura\` |

Las capturas no se borran automáticamente. Limpia la carpeta de vez en cuando.

## Problemas frecuentes

| Qué ves | Qué hacer |
|---|---|
| No pasa nada | Prueba el comando en una terminal. En Windows, confirma que el acceso directo está en el Escritorio o en el menú Inicio |
| "No se pudo tomar la captura" | Instala una herramienta compatible en Linux. Revisa `/tmp/captura.log` |
| "Faltan claves" | Crea `gemini_key` o define `GEMINI_API_KEY` |
| "Claude no respondió" | Ejecuta `claude -p "hola"`. Si pide iniciar sesión, hazlo. Revisa `/tmp/captura.log` |
| "Gemini no respondió" | Revisa el registro. `400` o `403` indican una clave incorrecta. `429` indica que se agotó el límite |
| No aparecen notificaciones | Desactiva "No molestar". En Windows, activa las notificaciones |

## Privacidad

La captura completa se envía al proveedor seleccionado: Anthropic, Google u OpenRouter.
No uses AI-Capture delante de contraseñas, datos bancarios u otra información sensible.

## Licencia

[MIT](LICENSE)
