# Welcome Home

- Keep `start.ps1` as the setup entry point and document usage in `README.md`.
- Put each self-hosted project in its own immediate subfolder under `services/` with a Compose file. Prefer `compose.yaml`. The launcher discovers these folders automatically.
- To make a host port configurable, declare it under the top-level `x-setup-ports` mapping. Use the environment variable name as the key and an anchored Compose expression with a numeric default as its value. Reference that anchor in the port's `published` field. Keep `target` set to the container port. Follow the example in `services/n8n/compose.yaml`.
- Declare any fixed host ports in Compose. The launcher reports published ports after startup.
- Document required local settings in `.env.example`. Keep local `.env` files and credentials out of Git.
