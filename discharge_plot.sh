#!/bin/bash
gmt begin discharge png
  gmt basemap -R1998/2024/5/8 -JX15c/8c -Bxa5+l"Year" -Bya1+l"Discharge (log cfs)"
  gmt plot alamo_yearly.txt -i0,1 -W2p,black
gmt end

