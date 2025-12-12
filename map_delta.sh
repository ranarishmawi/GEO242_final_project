#!/bin/bash

gmt begin map_delta png

# Close-up vew of the Alamo River delta in the Salton Sea
    gmt basemap -R-116.1/-115.3/33.0/33.4 -JM15c -Baf

# High-resolution relief (similar to Google Earth)
    gmt grdimage delta_relief.nc -Crelief -I+d

# Lake + shoreline
    gmt coast -Df -W0.6p,black -Clightblue

#Label
    gmt text -F+f12p,Helvetica-Bold,black+jCM << EOF
-115.85 33.30 Salton Sea
EOF

    gmt text -F+f11p,Helvetica-Bold,black+jTL << EOF
-115.60 33.20 Alamo River Delta
EOF

gmt end show

