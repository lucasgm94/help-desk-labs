# Troubleshooting Log

## 1. `osqueryd` TLS vs. HTTP Mismatch (`wrong version number`)
- **Symptom:** Repeated enrollment failures in `osqueryd` logs: `Request error: wrong version number` against `http://100.102.178.0:1337`.
- **Cause:** `osqueryd` expects HTTPS on TLS enrollment endpoints while the lab Fleet instance runs in plain HTTP mode (`FLEET_SERVER_TLS=false`).
- **Resolution:** Stopped and disabled `osqueryd` (`sudo systemctl stop osqueryd && sudo systemctl disable osqueryd`) to keep logs clean and continue policy authoring via the Fleet web UI without adding a local TLS reverse proxy yet.

## 2. `docker compose` Flag Error & Existing Standalone Containers
- **Symptom:** Running `docker compose up -d` inside `~/fleet-pkg` failed with `unknown shorthand flag: 'd' in -d`.
- **Cause:** The directory was empty and the Compose plugin was not available in that command context, while the lab containers (`fleet-mysql`, `fleet-redis`, `fleet-preview`) already existed from prior setup.
- **Resolution:** Verified existing containers with `docker ps -a` and started them directly with `docker start fleet-mysql fleet-redis` followed by `docker start fleet-preview`.

## 3. `fleetctl` Download / Setup Friction
- **Symptom:** An automated download command returned empty output, causing subsequent steps to fail due to a missing binary or package.
- **Resolution:** Avoid chained commands without checking output first; verify downloaded files before running installation or setup steps.

## 4. Lab Shutdown & Tailscale Housekeeping
- **Practice:** Stop Fleet containers, shut down `lab-ubuntu` cleanly, and disconnect Tailscale on the workstation when finishing a lab session.