@echo off
echo Creating test file...
echo Secret message 123 > test_in.txt
echo.
echo Step 1: Combine password and data...
(copy /B con test_combined.txt >nul) <nul
echo password123 > test_combined.txt
type test_in.txt >> test_combined.txt
echo.
echo Step 2: Encrypt...
snuffle.exe < test_combined.txt > test_enc.bin
echo.
echo Step 3: Decrypt...
echo password123 > test_dec_input.txt
type test_enc.bin >> test_dec_input.txt
unsnuffle.exe < test_dec_input.txt > test_out.txt
echo.
echo Original:
type test_in.txt
echo.
echo Decrypted:
type test_out.txt
echo.
fc test_in.txt test_out.txt
del test_*.txt test_enc.bin 2>nul

