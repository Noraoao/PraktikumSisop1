#!/bin/bash

echo "Masukkan tanggal: "
read tanggal

zipfile="backup_log_${tanggal}.zip"

zip $zipfile *_${tanggal}.log
echo "Log berhasil diarsipkan."

echo "Isi arsip: "
unzip -l $zipfile
