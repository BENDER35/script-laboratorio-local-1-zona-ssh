# Mirror Status
- GitHub: https://github.com/BENDER35/sc_lab_ssh_loc
- GitLab: https://gitlab.com/BENDER_5000/sc_lab_ssh_loc

This project is mirrored between GitHub and GitLab for backup and accessibility.


Conexión y Catálogo de Vulnerabilidades. Herramienta didáctica para practicar SSH en **red local** con equipos propios o autorizados, con menú de perfiles y catálogo educativo de vulnerabilidades.

> **Uso ético y legal**: solo para sistemas propios o con autorización explícita. El acceso no autorizado es ilegal.

## Archivos

- `ssh_connect.sh`: versión Bash (Linux/macOS/WSL).
- `ssh_connect.ps1`: versión PowerShell (Windows).
- `ssh_profiles.csv`: se crea automáticamente al guardar perfiles.

## Funciones

- **Conexión manual SSH**: host/IP, usuario, puerto, contraseña o clave privada, modo verbose, confirmación antes de conectar.
- **Perfiles de hosts**: guardar, listar, usar y eliminar perfiles de laboratorio.
- **Catálogo educativo de vulnerabilidades SSH**: CVEs curadas relevantes/históricas para OpenSSH/Linux/multiplataforma y Windows, con resumen, mitigación y referencia.
- **Checklist de hardening**: recomendaciones básicas para Linux y Windows.

## Uso

### Linux / macOS / WSL
```bash
chmod +x ssh_connect.sh
./ssh_connect.sh
```

### Windows (PowerShell)
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\ssh_connect.ps1
```

### Windows (ejecutable .exe)
Descarga `script-laboratorio-local-1-zona-ssh.exe` desde la pestaña Releases. Es un lanzador ligero: extrae el `.ps1` embebido a `%LOCALAPPDATA%\script-laboratorio-local-1-zona-ssh\` y lo abre con Windows PowerShell (incluido en Windows 10/11). No es una compilación nativa del script.

## Requisitos

- Cliente: `ssh` (openssh-client / OpenSSH Client de Windows).
- Servidor remoto: OpenSSH Server activo en Linux o Windows, y acceso de red permitido en el firewall de tu laboratorio.

## Nota importante sobre el catálogo

El catálogo de vulnerabilidades es **curado y educativo**, no exhaustivo. Incluye CVEs conocidas y relevantes (antiguas y recientes) para aprender mitigación. Para cobertura completa y actualizada, verifica:

- [NVD - National Vulnerability Database](https://nvd.nist.gov/)
- [OpenSSH Security / Release Notes](https://www.openssh.com/releasenotes.html)
- [Microsoft Security Response Center](https://msrc.microsoft.com/)

## Buenas prácticas

- Usa claves SSH y contraseñas fuertes.
- Limita SSH a la red local.
- Aplica actualizaciones del sistema y de OpenSSH.
- Revisa logs y usa rate limiting/fail2ban donde corresponda.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`ssh_connect.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/script-laboratorio-local-1-zona-ssh.cmd` / `windows/script-laboratorio-local-1-zona-ssh.ps1`, o el lanzador de raíz: `ssh_connect.ps1` | `powershell -ExecutionPolicy Bypass -File windows\script-laboratorio-local-1-zona-ssh.ps1 --list` · `windows\script-laboratorio-local-1-zona-ssh.cmd` |
| Android (APK) | `android/script-laboratorio-local-1-zona-ssh.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/script-laboratorio-local-1-zona-ssh.sh` | `bash termux/script-laboratorio-local-1-zona-ssh.sh --install` · `bash termux/script-laboratorio-local-1-zona-ssh.sh --list` · `bash termux/script-laboratorio-local-1-zona-ssh.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/script-laboratorio-local-1-zona-ssh · GitLab: https://gitlab.com/BENDER_5000/script-laboratorio-local-1-zona-ssh
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
