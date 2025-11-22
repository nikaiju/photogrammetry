set fallback

map video:
  sudo modprobe v4l2loopback
  gphoto2 --stdout --capture-movie | ffmpeg -i - -vcodec rawvideo -pix_fmt yuv420p -threads 0 -f v4l2 /dev/video{{video}}

capture video rate output_dir:
  mkdir -p $HOME/Pictures/photogrammetry/{{output_dir}}
  ffmpeg -i /dev/video{{video}} -vf "fps=1/{{rate}}" -q:v 2 $HOME/Pictures/photogrammetry/{{output_dir}}/output_%04d.jpg
