.PHONY: serve build

serve:
	cd site && hugo server

build:
	cd site && hugo build --minify --cleanDestinationDir
