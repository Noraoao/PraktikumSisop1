#!/bin/bash

echo "Nama: "
read nama

echo "Aktivitas: "
read aktivitas

echo "Durasi: "
read durasi

echo "Waktu mulai: "
read waktu

tanggal=$(echo "$waktu" | cut -d' ' -f1)

dd=$(echo "$tanggal" | cut -d'-' -f1)
mm=$(echo "$tanggal" |  cut -d'-' -f2)
yyyy=$(echo "$tanggal" | cut -d'-' -f3)

format_tgl="$dd$mm$yyyy"

file="${nama}_${format_tgl}.log"

timestamp=$(date "+%Y-%m-%d %H:%M:%S")

aktivitas=$(echo "$aktivitas" | sed 's/_/ /g')

if [ "$durasi" -gt 21600 ]; then echo "[ALERT] $timestamp : $nama $aktivitas selama $durasi detik" >> "$file"
else echo "[ACCEPTED] $timestamp : $nama $aktivitas selama $durasi detik" >> "$file" 
fi 

echo "Log tersimpan di $file"
