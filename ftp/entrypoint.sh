#!/usr/bin/bash


# Eliminar el fichero /etc/vsftpd.conf
# Todos los ficheros de configuración estarán en /etc/vsftpd
/usr/bin/rm /etc/vsftpd.conf

# Crear usuario para conectarse al servidor
# No crear el usuario como usuario de sistemas (id < 1000), para poder
# hacer el "Autocorreción: punto 3
/usr/sbin/useradd -m -s /bin/false ftp-user
chpasswd <<< 'ftp-user:abc123'

# Levantar servidor ftp
/usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf
# vsftpd -olisten=NO /etc/vsftpd.conf -oftpd_banner=blah