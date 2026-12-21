-- Policy: Linux-Puerto-22-Escuchando
-- Target: Linux
-- Description: Detects whether any process is listening on port 22 (SSH) on Linux hosts.
-- Resolution: Verify if SSH access is required and restrict exposure via firewall rules.

SELECT pid, port, protocol, address
FROM listening_ports
WHERE port = 22;