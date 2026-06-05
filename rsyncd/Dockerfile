FROM alpine:3.20

RUN apk add --no-cache rsync

# create directories
RUN mkdir -p /etc/rsync /traffic /health

COPY rsyncd.conf rsyncd.secrets /etc/

EXPOSE 873

CMD ["rsync", "--daemon", "--no-detach", "--config=/etc/rsyncd.conf"]