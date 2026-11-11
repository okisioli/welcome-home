# Welcome Home

Set up self-hosted services and command-line tools on a Windows laptop. Run this from the repo in PowerShell:

```powershell
./start.ps1
```

- **Services.** Install and start Docker Desktop with Docker Compose first. The launcher asks about each Compose project under `services/`. Services with `setup.json` prompt for missing required settings, mask secret input, and save values in a Git-ignored `.env.local` in their folder. Existing values are reused. For optional workflow credentials and settings, use the service's `.env.example` as a reference.
- **Local settings.** The launcher loads `.env` when present, then `.env.local`; shell environment variables take precedence over both. Local files contain plaintext settings and secrets: keep them private and retain them with your backups.
- **Host ports.** Press Enter to accept the configured port, or enter a different port when prompted. An override applies to that run. Set the port in the service's `.env.local` to make it the default for future runs.
- **It's a Plan.** Follow [its setup instructions](services/itsaplan/README.md): prepare HTTPS routing and independent secrets, then enter the URLs and secrets when prompted. The launcher discovers it alongside n8n and starts its database, storage, migrations, and application containers.
- **Cloudflare Tunnel.** Use the host-side TCP port printed under `PORTS`. For n8n with its default port, the origin is `http://localhost:5678` when the tunnel connector runs directly on the same laptop. n8n installs its dependencies at startup and may take a few minutes to respond.
- **CLI tools.** After the service prompts, the launcher offers to run `install-cli-tools.ps1`. The installer uses `.toolbelt` and skips tools that are already available. Install Windows App Installer if `winget` is missing.

On a new machine, `start.ps1` bootstraps the selected services only after Docker is installed and running. n8n installs its runtime dependencies on container startup and creates its persistent data volume; its integration credentials are needed by the corresponding workflows, not for starting n8n. It's a Plan additionally requires the configuration above. The launcher neither provisions HTTPS tunnels nor waits for application readiness; complete each application's first-account setup in its web interface.
