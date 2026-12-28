BIND ?= 127.0.0.1
PORT ?= 1313
HUGO_CACHE_DIR ?= $(CURDIR)/.cache/hugo

.PHONY: runserver build clean init-git

runserver:
	hugo server --bind "$(BIND)" --port "$(PORT)" --baseURL "http://$(BIND):$(PORT)/" --cacheDir "$(HUGO_CACHE_DIR)"

build:
	hugo --minify --cleanDestinationDir --cacheDir "$(HUGO_CACHE_DIR)" $(if $(HUGO_BASE_URL),--baseURL "$(HUGO_BASE_URL)")

clean:
	rm -rf public resources/_gen .hugo_build.lock .cache/hugo

init-git:
	@test -f .git/HEAD || git init -b main
	@git remote get-url origin >/dev/null 2>&1 || git remote add origin git@github.com:GrassIncGames/grassincgames.com.git
