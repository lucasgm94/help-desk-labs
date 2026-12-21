-- Policy: Linux-Paquete-Curl-Instalado
-- Target: Linux
-- Description: Checks whether the 'curl' package is listed in dpkg/APT packages on Debian/Ubuntu hosts.
-- Resolution: Install curl using 'sudo apt-get update && sudo apt-get install -y curl' if required.

SELECT name, version, arch
FROM deb_packages
WHERE name = 'curl';