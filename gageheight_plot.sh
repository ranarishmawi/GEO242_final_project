gmt begin gageheight png
    gmt basemap -R1998/2024/60/75 -JX15c/7c \
        -Bxaf+l"Year" -Byaf+l"Gage Height (ft)" -BWeSn
    gmt plot alamo_gage_yearly.txt -W1.5p,black
gmt end show

