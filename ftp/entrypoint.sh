#!/usr/bin/bash


# Eliminar el fichero /etc/vsftpd.conf
# Todos los ficheros de configuración estarán en /etc/vsftpd
/usr/bin/rm /etc/vsftpd.conf

# Crear usuario para conectarse al servidor
# No crear el usuario como usuario de sistemas (id < 1000), para poder
# hacer el "Autocorreción: punto 3
/usr/sbin/useradd -m -s /usr/bin/bash ftp-user
chpasswd <<< 'ftp-user:abc123'

/usr/sbin/useradd -m -s /usr/bin/bash ftp-chroot
chpasswd <<< 'ftp-chroot:abc123'

/usr/sbin/useradd -m -s /usr/bin/bash sauron
chpasswd <<< 'sauron:abc123'

/usr/bin/mkdir -p /sauron/uploads && /usr/bin/chown -R sauron:sauron /sauron/uploads \
&& /usr/bin/chmod 777 /sauron/uploads

/usr/bin/mkdir -p /ftp_server/public_html && /usr/bin/chown -R root:root /ftp_server/public_html
/usr/bin/chmod 755 /ftp_server
/usr/bin/chmod 777 /ftp_server/public_html


# Configurar los logs
# Error del kernel (por andar dentro de un namespace):
#   rsyslogd: imklog: cannot open kernel log (/proc/kmsg): Permission denied.
#   rsyslogd: activation of module imklog failed [v8.2504.0 try https://www.rsyslog.com/e/2145 ]
# Solución:
#   No utilizar el módulo imklog (Kernel Log Input Module). Esto maneja los logs de dmesg y de /var/log/kern.log
sed -i '/imklog/s/^/#/' /etc/rsyslog.conf

# rsyslogd: pidfile '/run/rsyslogd.pid' and pid 172 already exist.
rm -f /run/rsyslogd.pid

# rsyslogd

log_file="/var/log/vsftpd.log"
[[ ! -f "${log_file}" ]] && touch "${log_file}" \
&& /usr/bin/chown root:ftp "${log_file}" && /usr/bin/chmod 660 "${log_file}"

# Levantar servidor ftp
/usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf
#vsftpd -olisten=NO /etc/vsftpd/vsftpd.conf -oftpd_banner=blah