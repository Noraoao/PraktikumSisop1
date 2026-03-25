#!/bin/bash 

awk -F',' 'NR>1 {gsub("_", " "); if($3>=7200){ print "["$1"] "$2" selama "$3" detik pada 07032026" } }' losiento.csv
