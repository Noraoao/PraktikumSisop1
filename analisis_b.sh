#!/bin/bash

awk -F',' \
'NR>1 {split($4,t," "); split(t[2],w,":");\ 
if(t[1]<="05-03-2026" && t[1]>="01-03-2026")\
{if($1=="Punch" && $2 ~ /tidur/ && w[1]>12) pcount++;\
if($1=="Wilson" && $2 ~ /makan/ && w[1]>=9 && w[1]<=19) wcount++; }}\
END{ if(pcount==" ") pcount=0; if(wcount==" ") print wcount=0;\
print "[Punch] tidur sebanyak "(pcount+0)" kali di atas pukul 12.00 siang.";\
print "[Wilson] makan sebanyak "(wcount+0)" kali dari pukul 09.00 sampai 19.00";}' losiento.csv
