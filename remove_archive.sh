#!/bin/bash

find . -name "backup_log_*.zip" -mtime +7 -delete 
echo "Arsip lama dihapus."
