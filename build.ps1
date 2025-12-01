cp -R -Force slides/img build/
cp -R -Force slides/themes build/themes
#docker run --rm -v ${PWD}:/mnt/  marpteam/marp-cli -I /mnt/slides/   -o /mnt/build/ --html
marp  -I .\slides\  -o .\build\ --html

docker run  --rm -it -v  ${PWD}/build/:/home/uv-example-user/src/mnt  htmlimgembedder:latest uv run html_img_embedder.py  mnt/Slides.html mnt/Slides_standAlone.html
