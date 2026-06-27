# Makefile for Windows with GCC
# Compatible with MinGW/MSYS2

CC=gcc
CCOPTS=-O2 -Wall -std=c99

# Windows executable extensions
EXE_EXT=.exe

default: all

all: snuffle$(EXE_EXT) unsnuffle$(EXE_EXT)

snuffle$(EXE_EXT): snuffle.o hash512.o sboxes.o
	$(CC) $(CCOPTS) -o snuffle$(EXE_EXT) snuffle.o hash512.o sboxes.o

unsnuffle$(EXE_EXT): unsnuffle.o hash512.o sboxes.o
	$(CC) $(CCOPTS) -o unsnuffle$(EXE_EXT) unsnuffle.o hash512.o sboxes.o

snuffle.o: snuffle.c snefru.h
	$(CC) $(CCOPTS) -c snuffle.c

unsnuffle.o: unsnuffle.c snefru.h
	$(CC) $(CCOPTS) -c unsnuffle.c

hash512.o: hash512.c snefru.h
	$(CC) $(CCOPTS) -c hash512.c

sboxes.o: sboxes.c snefru.h
	$(CC) $(CCOPTS) -c sboxes.c

clean:
	@if exist *.o del /Q *.o 2>nul
	@if exist snuffle$(EXE_EXT) del /Q snuffle$(EXE_EXT) 2>nul
	@if exist unsnuffle$(EXE_EXT) del /Q unsnuffle$(EXE_EXT) 2>nul

test:
	@echo Testing encryption and decryption...
	@echo Hello, World! This is a test message. > test_input.txt
	@(echo mypassword && type test_input.txt) | snuffle$(EXE_EXT) > test_encrypted.bin
	@(echo mypassword && type test_encrypted.bin) | unsnuffle$(EXE_EXT) > test_output.txt
	@echo.
	@echo Original:
	@type test_input.txt
	@echo.
	@echo Decrypted:
	@type test_output.txt
	@echo.
	@fc test_input.txt test_output.txt > nul 2>&1
	@if %errorlevel% == 0 (echo *** TEST PASSED! Files match perfectly! ***) else (echo *** TEST FAILED! Files do not match! ***)
	@del test_encrypted.bin test_output.txt test_input.txt 2>nul

.PHONY: all clean test
