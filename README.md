# Welcome Home

Set up self-hosted services and command-line tools on a Windows laptop. Run this from the repo in PowerShell:

```powershell
./start.ps1
```

- **Services.** Install and start Docker Desktop with Docker Compose first. The launcher asks about each Compose project under `services/`. For services with an `.env.example`, copy it to `.env` in that service folder and fill in the settings needed by your workflows.
- **Host ports.** Press Enter to accept the configured port, or enter a different port when prompted. An override applies to that run. Set the port in the service's `.env` to make it the default for future runs.
- **Cloudflare Tunnel.** Use the host-side TCP port printed under `PORTS`. For n8n with its default port, the origin is `http://localhost:5678` when the tunnel connector runs directly on the same laptop. n8n installs its dependencies at startup and may take a few minutes to respond.
- **CLI tools.** After the service prompts, the launcher offers to run `install-cli-tools.ps1`. The installer uses `.toolbelt` and skips tools that are already available. Install Windows App Installer if `winget` is missing.

## GitHub Actions

[Use the shared .NET library CI and NuGet.org workflows](docs/dotnet-library-workflows.md).
