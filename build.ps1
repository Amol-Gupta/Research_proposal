# Build and embed images (as before)
cp -Recurse -Force .\slides\img .\build\img
cp -Recurse -Force .\slides\themes .\build\themes
marp -I .\slides\ -o .\build\ --html

docker run --rm -v ${PWD}/build:/home/uv-example-user/src/mnt amolgupta87/html-img-embedder:latest uv run html_img_embedder.py mnt/Slides.html mnt/Slides_standAlone.html

# Simulate the GitHub Actions copy step behavior:
if (Test-Path .\build\Slides_standAlone.html) {
  Copy-Item -Force .\build\Slides_standAlone.html .\build\index.html
  Write-Output 'Copied Slides_standAlone.html -> build/index.html'
} else {
  Write-Error 'Error: build/Slides_standAlone.html not found; failing the job'
  exit 1
}