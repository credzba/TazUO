.PHONY: build-debug build-release run run-debug run-release

build-debug:
	dotnet build -c Debug

build-release:
	dotnet build -c Release

run: run-debug

run-debug: build-debug
	cd bin/Debug && LD_LIBRARY_PATH="$$PWD/lib64" MONO_THREADS_SUSPEND=preemptive mono ClassicUO.exe

run-release: build-release
	cd bin/Release && LD_LIBRARY_PATH="$$PWD/lib64" MONO_THREADS_SUSPEND=preemptive mono ClassicUO.exe
