@echo off
echo Testing encryption and decryption...
echo.
echo Creating test input file...
echo Test message for encryption > test_input.txt
echo Another line of data >> test_input.txt
echo.
echo Encrypting with password "mypassword123"...
echo mypassword123 | snuffle.exe < test_input.txt > test_encrypted.bin
echo.
echo Decrypting...
echo mypassword123 | unsnuffle.exe < test_encrypted.bin > test_output.txt
echo.
echo Original file:
type test_input.txt
echo.
echo Decrypted file:
type test_output.txt
echo.
echo Comparing files...
fc test_input.txt test_output.txt > nul
if %errorlevel% == 0 (
    echo.
    echo *** TEST PASSED! Files match perfectly! ***
) else (
    echo.
    echo *** TEST FAILED! Files do not match! ***
)
echo.
echo Cleaning up...
del test_encrypted.bin test_output.txt test_input.txt
echo Done.

