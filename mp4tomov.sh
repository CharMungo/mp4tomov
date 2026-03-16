#!/usr/bin/bash


for arg in "$@"
do
				filename="${arg%.*}"

				ffmpeg -i "$arg" -c:v prores_ks -profile:v 3 -c:a pcm_s16le "$filename.mov"

				rm "$arg"
done
