# Welcome Home

Set up self-hosted services and command-line tools on a Windows laptop. Run this from the repo in PowerShell:

```powershell
./start.ps1
```

- **Services.** Install and start Docker Desktop with Docker Compose first. The launcher asks about each Compose project under `services/`. For services with an `.env.example`, copy it to `.env` in that service folder and fill in the settings needed by your workflows.
- **Host ports.** Press Enter to accept the configured port, or enter a different port when prompted. An override applies to that run. Set the port in the service's `.env` to make it the default for future runs.
- **Cloudflare Tunnel.** Use the host-side TCP port printed under `PORTS`. For n8n with its default port, the origin is `http://localhost:5678` when the tunnel connector runs directly on the same laptop. n8n installs its dependencies at startup and may take a few minutes to respond.
- **CLI tools.** After the service prompts, the launcher offers to run `install-cli-tools.ps1`. The installer uses `.toolbelt` and skips tools that are already available. Install Windows App Installer if `winget` is missing.

## Plex

1. Copy `services/plex/.env.example` to `services/plex/.env`. Set the four media paths below to existing folders accessible to Docker Desktop. Use forward slashes in Windows paths, for example `D:/Media/Movies`. Set `PLEX_PORT` to change the default host port of `32400`.
2. To claim the server on first startup, get a fresh [Plex claim token](https://www.plex.tv/claim/) and set `PLEX_CLAIM` in your local `.env`. Run `./start.ps1` and choose Plex. Once the server is claimed, clear the token from `.env`.
3. Open `http://localhost:32400/web` using the host port printed by the launcher. For each library, select its container path. Plex mounts all four media folders read-only and stores its configuration and database in a Docker volume.

| Library | Host path setting in `.env` | Container path |
| --- | --- | --- |
| Movies | `MOVIES_PATH` | `/media/movies` |
| TV Shows | `TV_PATH` | `/media/tv` |
| Movies CZ | `MOVIES_CZ_PATH` | `/media/movies-cz` |
| TV Shows CZ | `TV_SHOWS_CZ_PATH` | `/media/tv-shows-cz` |
