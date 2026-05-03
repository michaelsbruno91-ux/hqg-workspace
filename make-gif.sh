#!/bin/bash
# Usage: ./make-gif.sh input.mp4 start_time duration
ffmpeg -ss $2 -t $3 -i $1 -vf "fps=24,scale=720:-1:flags=lanczos,palettegen" palette.png
ffmpeg -ss $2 -t $3 -i $1 -i palette.png -vf "fps=24,scale=720:-1:flags=lanczos,paletteuse" output/$1.gif
rm palette.png
