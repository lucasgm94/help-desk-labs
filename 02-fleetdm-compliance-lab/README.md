# 🛡️ FleetDM Compliance Lab (Tailscale + Docker)

A hands-on IT support and endpoint compliance lab built to practice private networking with **Tailscale**, self-hosted **FleetDM** on Docker, and **osquery SQL policy logic**.

## 🎯 Objectives

- Connect an admin workstation and an Ubuntu VM over a private **Tailscale** mesh network without exposing ports to the public internet.
- Deploy a local **FleetDM** server using standalone Docker containers (`fleet-mysql`, `fleet-redis`, `fleet-preview`) in HTTP mode (`FLEET_SERVER_TLS=false`) on port `1337`.
- Design and document endpoint compliance policies using `osquery` SQL queries.
- Document real troubleshooting blockers and pragmatic scope decisions.

## 🏗️ Lab Architecture & Workflow

1. **Private Network (Tailscale):** Connected the Ubuntu VM (`lab-ubuntu`, Tailscale IP `100.102.178.0`) and the Windows workstation over Tailscale so the Fleet web UI can be reached privately at `http://100.102.178.0:1337`.
2. **FleetDM Deployment (Docker):** Running Fleet via standalone Docker containers (`fleet-mysql`, `fleet-redis`, `fleet-preview`) on `lab-ubuntu` with `FLEET_SERVER_TLS=false` on port `1337` to keep the lab simple and avoid certificate overhead during initial testing.
3. **Enrollment Blocker & Scope Decision:** When testing `osqueryd` enrollment against `http://100.102.178.0:1337`, `osqueryd` attempted HTTPS and failed with `wrong version number`. To avoid overcomplicating the lab with a local TLS reverse proxy, `osqueryd` was stopped and disabled (`systemctl stop/disable osqueryd`) and the focus shifted to practicing SQL policy logic directly in the Fleet dashboard.
4. **Compliance Policies:** Created and documented six Linux-targeted compliance policies covering OS detection, user auditing, package verification, listening network ports, and file system checks.

> **Language Note:** Policy names, descriptions, and resolution messages inside the Fleet Web UI were written in **Spanish** (as the lab is operated locally in Spanish), while this GitHub repository and its `.sql` documentation are translated into **English**.

## 📋 Policies Included

| File | Policy Name (Fleet UI) | Target | osquery Table | Purpose |
| --- | --- | --- | --- | --- |
| `policies/ubuntu-os-detected.sql` | `Ubuntu-Sistema-Detectado` | Linux | `os_version` | Detect whether the reported OS is Ubuntu. |
| `policies/linux-no-guest-account.sql` | `Linux-Sin-Cuenta-Guest` | Linux | `users` | Check for the presence of a local `guest` account. |
| `policies/linux-curl-installed.sql` | `Linux-Paquete-Curl-Instalado` | Linux | `deb_packages` | Check if the `curl` package is installed on Debian/Ubuntu. |
| `policies/linux-port-22-listening.sql` | `Linux-Puerto-22-Escuchando` | Linux | `listening_ports` | Detect whether any process is listening on port `22` (SSH). |
| `policies/linux-extra-uid-zero-users.sql` | `Linux-Usuarios-UID-Cero-Extra` | Linux | `users` | Check for local user accounts with `UID 0` other than `root`. |
| `policies/linux-extra-sudoers-files.sql` | `Linux-Archivo-Sudoers-Extra` | Linux | `file` | Check for additional configuration files in `/etc/sudoers.d/` (excluding `README`). |

## 🚀 Quick Start / Session Lifecycle

Start the lab containers in order after booting `lab-ubuntu` and connecting Tailscale:

```bash
docker start fleet-mysql fleet-redis
docker start fleet-preview
```

Stop the containers before shutting down the VM:

```bash
docker stop fleet-preview fleet-redis fleet-mysql
sudo shutdown -h now
```

## 🔧 Troubleshooting & Notes

See `docs/troubleshooting.md` for details on:

- `osqueryd` TLS vs. HTTP mismatch (`Request error: wrong version number`).
- `docker compose` flag error and managing existing standalone containers via `docker start`.
- `fleetctl` download/setup friction.
- Lab shutdown and Tailscale housekeeping.

## 🔮 Future Improvements

- Set up a local TLS reverse proxy (`nginx` or Caddy) with a self-signed certificate if resuming `osqueryd` enrollment on the HTTP lab server.
- Validate live Passing / Failing policy evaluations against a connected endpoint.