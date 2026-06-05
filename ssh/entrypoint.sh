#!/bin/sh

ssh -i /ssh_key/key \
    -o StrictHostKeyChecking=no \
    debian@10.2.1.6 \
    -R 8873:rsyncd:873 \
    "inotifywait -m -r -e close_write --format '%w%f' /opt/traffic/ | while read -r FILE; do until sudo rsync -avz --partial --append \"\$FILE\" localhost::traffic --port=8873; do sleep 5; done; done"