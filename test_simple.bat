@echo off
echo Creating test input with password and data...
(echo password123 && echo Hello World! This is a test message.) > test_full_input.txt
echo.
echo Encrypting...
snuffle.exe < test_full_input.txt > test_encrypted.bin
echo.
echo Creating decryption input...
(echo password123 && type test_encrypted.bin) > test_dec_input.txt
echo.
echo Decrypting...
unsnuffle.exe < test_dec_input.txt > test_decrypted.txt
echo.
echo Original data (after password):
type test_full_input.txt | findstr /V "password123"
echo.
echo Decrypted data:
type test_decrypted.txt
echo.
echo Files sizes:
dir test_encrypted.bin test_decrypted.txt | findstr "test_"
echo.
del test_*.txt test_*.bin 2>nul

