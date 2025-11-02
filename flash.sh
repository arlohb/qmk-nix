#!/usr/bin/env bash

# qmk setup --home ./qmk_firmware --yes

qmk compile -kb sofle -km arlohb -e CONVERT_TO=rp2040_ce

sudo echo "Got sudo privileges"

echo -e "Press QK_BOOT now"

inotifywait -m /dev -e create |
    while read dir action file; do
        echo "Seen $dir$file"
        echo $file | grep -qE "^sd[a-z]+[0-9]"
        if [[ ${PIPESTATUS[1]} -eq 0 ]]; then
            echo "Found kbd at $dir$file"
            sudo mount $dir$file /media --mkdir
            sudo cp ./qmk_firmware/sofle_rev1_arlohb_rp2040_ce.uf2 /media
            echo "Flashed :)"
            exit
        fi
    done

