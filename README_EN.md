# script laboratorio local 1, zona SSH

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentation available in Spanish, English and Asturian (bable).

## Description

Conexión y Catálogo de Vulnerabilidades. Herramienta didáctica para practicar SSH en red local con equipos propios o autorizados, con menú de perfiles y catálogo educativo de vulnerabilidades.

## Main files

- `scripts/sync-mirrors.sh`
- `ssh_connect.ps1`
- `ssh_connect.sh`


## Requirements

- Git and a Bash terminal (Linux, macOS or WSL).
- Python 3 or PowerShell depending on the script.
- Execute permission: `chmod +x *.sh`.

## Installation

```bash
git clone https://github.com/BENDER35/script-laboratorio-local-1-zona-ssh.git
cd script-laboratorio-local-1-zona-ssh
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usage

```bash
chmod +x ssh_connect.sh
./ssh_connect.sh
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Run `--help` to see the actual options.

## Automatic mirror

Bidirectional synchronization GitHub ↔ GitLab using GitHub Actions and GitLab CI. Tokens are stored as secrets (`GITLAB_TOKEN` on GitHub, `GH_TOKEN` on GitLab).

- GitHub: `BENDER35/script-laboratorio-local-1-zona-ssh`
- GitLab: `BENDER_5000/script-laboratorio-local-1-zona-ssh`

To force a manual sync, run `scripts/mirror-to-gitlab.sh` or `scripts/mirror-to-github.sh`.

## License

See the `LICENSE` file in the repository.

## Windows usage

- **WSL2 (recommended):** run `wsl --install`, open Ubuntu and use the `.sh` scripts as on Linux.
- **Native PowerShell:** the mirror scripts have `.ps1` versions in `scripts/`:

```powershell
$env:GITLAB_TOKEN = "your-gitlab-token"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "your-github-token"
.\scripts\mirror-to-github.ps1
```

- If the main script is Bash-only, run it from WSL or Git Bash.
