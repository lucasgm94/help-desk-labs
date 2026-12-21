-- Policy: Linux-Archivo-Sudoers-Extra
-- Target: Linux
-- Description: Checks for additional configuration files inside /etc/sudoers.d/ (excluding README).
-- Resolution: Review each file and confirm any elevated or NOPASSWD rules are authorized.

SELECT path, size, mode, uid, gid
FROM file
WHERE path LIKE '/etc/sudoers.d/%'
  AND filename != 'README';