.PHONY: build-debug build-release run run-debug run-release

build-debug:
	dotnet build -c Debug

build-release:
	dotnet build -c Release

run: run-debug

run-debug: build-debug
	cd bin/Debug/net10.0/linux-x64 && ./TazUO

run-release: build-release
	cd bin/Release/net10.0/linux-x64 && ./TazUO
