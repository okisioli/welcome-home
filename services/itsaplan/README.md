# It's a Plan

Uses the [official Docker stack](https://itsaplan.dev/deploy/docker) with published images, persistent database/attachment/backup volumes, and automatic bucket initialization and database migrations. No Bun installation or upstream source checkout is needed.

## First setup

1. Install and start Docker Desktop with Linux containers and Docker Compose.
2. Choose public HTTPS origins for `APP_URL` and `API_URL` under the same registrable domain, such as `https://plan.example.com` and `https://plan-api.example.com`.
3. Generate four independent secrets for `POSTGRES_PASSWORD`, `BETTER_AUTH_SECRET`, `APP_ENCRYPTION_KEY`, and `S3_SECRET_ACCESS_KEY`. Use a password manager or the PowerShell snippet below once per secret. The database password prompt requires 64 hexadecimal characters; the other secret prompts require at least 32 characters. Retain the encryption key and storage credentials when restarting or restoring data.
4. Configure your TLS reverse proxy or Cloudflare Tunnel: route the web hostname to `http://localhost:3001` and the API hostname to `http://localhost:3000` if the connector runs directly on this machine. Match any host-port overrides. PostgreSQL and RustFS have no published ports.
5. Run `./start.ps1` from the repository root and select `itsaplan`. Enter the URLs, secrets, and RustFS username at the prompts. Secrets are masked; settings are saved in this folder's Git-ignored `.env.local` and reused on subsequent runs. This file contains plaintext secrets: keep it private and backed up. No manual file copy is needed; `.env.example` documents optional overrides.
6. Open `APP_URL` once startup completes; the first registered account becomes the administrator. Configure mail, AI providers and Telegram in the application as needed.

Generate one URL-safe 32-byte secret locally (repeat for each secret):

```powershell
$bytes = New-Object byte[] 32
$rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
try { $rng.GetBytes($bytes) } finally { $rng.Dispose() }
([BitConverter]::ToString($bytes)).Replace('-', '').ToLowerInvariant()
```

`start.ps1` discovers this folder, collects missing settings before Compose validation, and prompts for both host ports. It does not generate secrets, install Docker, configure HTTPS routing, or wait for the web application to become healthy. With those prerequisites satisfied, Compose pulls images, creates volumes, initializes attachment storage, and migrates the database before starting the API, worker, and bot. Existing `.env` settings remain supported; `.env.local` overrides them and shell variables override both. Edit `.env.local` to change saved values.

## Operations

From this folder, inspect startup with `docker compose --env-file .env.local logs migrate api web`. To update, back up the persistent data and local environment files, then run `docker compose --env-file .env.local pull` followed by `docker compose --env-file .env.local up -d`. If you also use `.env`, pass `--env-file .env --env-file .env.local` instead, matching the launcher. Set `VERSION` in `.env.local` to pin the application images to a release; the default is `latest`. Keep the database, attachment and pre-migration backup volumes when recreating containers. See the official guide for backup and restore considerations and optional proxy/cookie settings.
