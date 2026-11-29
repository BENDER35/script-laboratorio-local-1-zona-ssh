# script laboratorio local 1, zona SSH

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentación en castellán, inglés y bable/asturianu.

## Descripción

Conexión y Catálogo de Vulnerabilidades. ferramienta didáctica pa practicar SSH en rede local con equipos propios o autorizados, con menú de perfiles y catálogo educativo de vulnerabilidades.

## Ficheros principales

- `scripts/sync-mirrors.sh`
- `ssh_connect.ps1`
- `ssh_connect.sh`


## Requisitos

- Git y un terminal con Bash (Linux, macOS o WSL).
- Python 3 o PowerShell, según el script.
- Permisos d’execución: `chmod +x *.sh`.

## Instalación

```bash
git clone https://github.com/BENDER35/script-laboratorio-local-1-zona-ssh.git
cd script-laboratorio-local-1-zona-ssh
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usu

```bash
chmod +x ssh_connect.sh
./ssh_connect.sh
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Usa siempres `--help` pa ver les opciones reales.

## Espeyu automáticu

Sincronización bidireccional GitHub ↔ GitLab con GitHub Actions y GitLab CI. Los tokens guárden(se) como secretos (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab).

- GitHub: `BENDER35/script-laboratorio-local-1-zona-ssh`
- GitLab: `BENDER_5000/script-laboratorio-local-1-zona-ssh`

Pa forzar una sincronización manual, executa `scripts/mirror-to-gitlab.sh` o `scripts/mirror-to-github.sh`.

## Llicencia

Mira el ficheru `LICENSE` del repositoriu.
