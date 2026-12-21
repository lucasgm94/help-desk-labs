-- Policy: Linux-Sin-Cuenta-Guest
-- Target: Linux
-- Description: Checks whether a local 'guest' user account exists on the system.
-- Resolution: Review /etc/passwd and disable or remove the guest account if not required.

SELECT uid, gid, username, description, directory, shell
FROM users
WHERE username = 'guest';