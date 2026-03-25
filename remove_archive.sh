#!/bin/bash

cd ~/praksisop1
for file in backup_log_*.zip
do umurfile=$(stat -c %Y "$file")
      sekarang=$(date +%s)
      selisih=$(( (sekarang-umurfile)/86400))
if["$selisih" -gt 7]; then rm "$file"
fi
done
echo "File lama berhasil dihapus."
