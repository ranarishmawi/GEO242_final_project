#!/bin/bash

# Coordinates
GAGE_LON=-115.5969
GAGE_LAT=33.19894
SEA_LON=-115.85
SEA_LAT=33.30

gmt begin map png

# Region
    gmt basemap -R-122/-112/30/38 -JM15c -Baf

    gmt grdimage so_cal_relief.nc -Crelief -I+d

# Coastlines, lakes, borders
    gmt coast -Df \
        -W0.6p,black \
        -N1/0.6p,black \
        -N2/0.6p,black \
        -Slightblue \
        -Clightblue

# Points
    echo "$SEA_LON $SEA_LAT" | gmt plot -Sc0.25c -Gdodgerblue -W0.6p,black
    echo "$GAGE_LON $GAGE_LAT" | gmt plot -Sc0.25c -Gred -W0.6p,black

 # Legend
gmt legend -Dx1c/1c+w4.8c -F+p1p+gwhite@70 << EOF
S 0.25c c 0.25c dodgerblue 0.6p 0.8c Salton Sea
S 0.25c c 0.25c red        0.6p 0.8c Alamo River Gage
EOF

gmt end show

