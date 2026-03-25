#!/bin/bash

cd /home/nora/praksisop1

tanggal=25032026
zipfile="backup_log_${tanggal}.zip"

zip $zipfile *${tanggal}.log
echo "Log berhasil diarsipkan."
echo "Isi arsip: "
unzip -l $zipfile
