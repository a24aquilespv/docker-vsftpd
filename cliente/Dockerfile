FROM debian:13

RUN apt update && apt install -y \
    tnftp \
    lftp \
    neovim \
    nano \
    man-db \
    less \
    iproute2 \
    traceroute \
    iputils-ping \
    bind9-dnsutils \
    lsof

COPY --chmod=700 ./entrypoint.sh /cliente/entrypoint.sh


ENTRYPOINT [ "/cliente/entrypoint.sh" ]