# AI-Capture

[Español](README.md)

AI-Capture takes a screenshot, sends it to an AI, and shows the answer in a notification.
It opens no window and does not change the focus of the app you are using.

Use it to understand terminal errors, summarize on-screen text, or answer a question visible on your screen.

## How it works

1. You press your shortcut (for example `Ctrl+Alt+C`).
2. A notification says "Analizando…" (analyzing).
3. The notification is replaced by the AI answer.

The screenshot is saved in `Capturas`. The answer is added to the log.

## Choose an option

| System | Command | AI | Requirements |
|---|---|---|---|
| Linux | `captura` | Claude | [Claude Code](https://claude.com/claude-code) installed and signed in |
| Linux | `captura-api` | Gemini, with OpenRouter fallback | Free Gemini API key |
| Windows 10 and 11 | `captura-api.ps1` | Gemini, with OpenRouter fallback | Free Gemini API key |

Already use Claude Code: choose `captura`.
Do not use Claude Code: choose `captura-api` on Linux or `captura-api.ps1` on Windows.

## Linux

### Requirements

- `bash`, `python3`, `notify-send`, and `systemd`
- One available screenshot tool:

  | Tool | Desktop |
  |---|---|
  | `cosmic-screenshot` | COSMIC (Pop!_OS) |
  | `gnome-screenshot` | GNOME |
  | `spectacle` | KDE Plasma |
  | `grim` | Sway, Hyprland, and other wlroots environments |
  | `scrot` | X11 |

### Install

```bash
git clone https://github.com/JRP-07/AI-Capture.git
cd AI-Capture
```

Choose and run the installer you need:

```bash
./install-captura.sh
```

Or, to use Gemini:

```bash
./install-captura-api.sh
```

Each installer copies only its command to `~/.local/bin` and tells you if that folder is missing from your `PATH`.
They do not install packages or save API keys.

### Set up `captura` with Claude

No API key is needed.
Check that Claude Code works:

```bash
claude -p "hello"
```

Complete the Claude Code sign-in flow if it asks you to sign in.

### Set up `captura-api` with Gemini

1. Create a key at <https://aistudio.google.com/apikey>.
2. Save the key:

   ```bash
   mkdir -p ~/.config/captura
   echo "YOUR_GEMINI_KEY" > ~/.config/captura/gemini_key
   chmod 600 ~/.config/captura/gemini_key
   ```

You can save several keys in `gemini_key`, one per line.
The first key is primary. Other keys are used if the previous one fails.

You can also use environment variables:

```bash
export GEMINI_API_KEY="YOUR_GEMINI_KEY"
export OPENROUTER_API_KEY="YOUR_OPENROUTER_KEY"
```

OpenRouter is optional. AI-Capture uses it only when every Gemini key fails.

### Test Linux

Before creating the shortcut, run:

```bash
captura
```

or:

```bash
captura-api
```

The answer should appear as a notification and in the terminal.

### Add the Linux shortcut

Create a custom shortcut that runs `captura` or `captura-api`.
If the desktop cannot find the command, use `/home/<user>/.local/bin/captura`.

Instructions by environment:

- **COSMIC:** Settings → Keyboard → Keyboard Shortcuts → Custom Shortcuts.
- **GNOME:** Settings → Keyboard → View and Customize Shortcuts → Custom Shortcuts.
- **KDE Plasma:** System Settings → Keyboard → Shortcuts → Add New → Command or Script.
- **Sway:** add `bindsym $mod+Shift+c exec captura`.
- **Hyprland:** add `bind = SUPER SHIFT, C, exec, captura`.

## Windows

### Create a Gemini key

Create a key at <https://aistudio.google.com/apikey> with your Google account.

### Download

1. Open <https://github.com/JRP-07/AI-Capture>.
2. Click **Code → Download ZIP**.
3. Extract the ZIP.
4. Copy `windows\captura.vbs` and `windows\captura-api.ps1` to a fixed folder, for example `C:\Users\<user>\AI-Capture\`.
5. Keep both files together.

### Save the key

Open **PowerShell** and run:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\captura"
Set-Content "$env:USERPROFILE\.config\captura\gemini_key" "YOUR_GEMINI_KEY" -NoNewline
```

You can save several keys, one per line.
To use OpenRouter, save a key in `$env:USERPROFILE\.config\captura\openrouter_key`.

### Create the shortcut

1. Right-click the desktop → **New → Shortcut**.
2. Enter this location:

   ```text
   wscript.exe "C:\Users\<user>\AI-Capture\captura.vbs"
   ```

3. Assign a name, for example `AI-Capture`.
4. Right-click the shortcut → **Properties**.
5. In **Shortcut key**, press `Ctrl+Alt+C`, then click **OK**.

The shortcut works only if the file is on the desktop or in the Start menu.

### Test Windows

Press the shortcut.
You should see "Analizando…" and then the answer.
No window should open.

## Usage

- Press the shortcut while the information you want to analyze is visible.
- AI-Capture captures the whole screen.
- On Windows, it captures every monitor.
- The answer appears in a notification.
- On Linux, it is also saved to the log.

To change the question, use `PROMPT`:

```bash
PROMPT="Translate the text on screen into English" captura
```

You can create several shortcuts with different questions.

## Configuration

| Variable | Version | Default | What it does |
|---|---|---|---|
| `PROMPT` | All | Summarize the screen, explain errors, and answer questions | Changes the question sent to the AI |
| `MODELO` | `captura` | `opus` | Choose `opus`, `sonnet`, or `haiku` |
| `ESFUERZO` | `captura` | `low` | Choose `low`, `medium`, or `high` |
| `MODELO` | `captura-api` on Linux | `gemini-2.5-flash` | Changes the Gemini model |
| `MODELO` | Windows | `gemini-flash-latest` | Changes the Gemini model |
| `MODELO_OR` | `captura-api` and Windows | `google/gemma-3-27b-it:free` | Changes the OpenRouter fallback model |

On Windows, open:

**Settings → System → About → Advanced system settings → Environment Variables**

To change the Windows prompt, editing `captura-api.ps1` is safer than creating `PROMPT`.
On Windows, `PROMPT` can also change the text shown by the `cmd` terminal.

## Where files go

| | Linux | Windows |
|---|---|---|
| Screenshots | `~/Imágenes/Capturas` | `Capturas` inside your Pictures folder |
| Log | `/tmp/captura.log` | `%TEMP%\captura.log` |
| Keys | `~/.config/captura/` | `%USERPROFILE%\.config\captura\` |

Screenshots are not deleted automatically. Clean the folder from time to time.

## Common problems

| What you see | What to do |
|---|---|
| Nothing happens | Test the command in a terminal. On Windows, confirm that the shortcut is on the desktop or in the Start menu |
| "No se pudo tomar la captura" | Install a supported screenshot tool on Linux. Check `/tmp/captura.log` |
| "Faltan claves" | Create `gemini_key` or set `GEMINI_API_KEY` |
| "Claude no respondió" | Run `claude -p "hello"`. Complete sign-in if requested. Check `/tmp/captura.log` |
| "Gemini no respondió" | Check the log. `400` or `403` indicates an invalid key. `429` indicates a quota limit |
| No notifications appear | Turn off Do Not Disturb. On Windows, enable notifications |

## Privacy

The complete screen is sent to the selected provider: Anthropic, Google, or OpenRouter.
Do not use AI-Capture where passwords, bank details, or other sensitive information are visible.

## License

[MIT](LICENSE)
