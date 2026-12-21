-- Policy: Ubuntu-Sistema-Detectado
-- Target: Linux
-- Description: Checks whether the host reports Ubuntu as its operating system.
-- Evaluation note: In Fleet, returning 0 rows means Passing; returning rows means Failing.

SELECT name, version, major, minor, patch, platform
FROM os_version
WHERE name LIKE '%Ubuntu%';