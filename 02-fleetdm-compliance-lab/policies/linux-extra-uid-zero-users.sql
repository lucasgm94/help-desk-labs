-- Policy: Linux-Usuarios-UID-Cero-Extra
-- Target: Linux
-- Description: Checks for local user accounts with UID 0 (root privileges) other than 'root'.
-- Resolution: Audit the detected account and adjust its UID or remove unauthorized access.

SELECT uid, gid, username, shell
FROM users
WHERE uid = 0 AND username != 'root';