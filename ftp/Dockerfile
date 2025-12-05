FROM debian:13

RUN apt update && apt install -y \
    vsftpd \
    tnftp \
    rsyslog \
    neovim \
    nano \
    man-db \
    less \
    iproute2 \
    traceroute \
    iputils-ping \
    bind9-dnsutils \
    lsof

# Borrar caché y *.deb luego

COPY --chown=root:ftp --chmod=750 ./entrypoint.sh /ftp/entrypoint.sh


ENTRYPOINT [ "/ftp/entrypoint.sh" ]