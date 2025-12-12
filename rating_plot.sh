#!/bin/bash

gmt begin rating png
    gmt basemap -R60/75/5/8 -JX12c/10c -Bxaf+l"Gage Height (ft)" -Byaf+l"Discharge (cfs)" -BWeSn
    gmt plot rating_xy.txt -Sc0.12c -Wthin
gmt end show

