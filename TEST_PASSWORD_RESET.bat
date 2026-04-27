@echo off
title Test Student Password Reset
color 0A
echo ========================================
echo     TEST STUDENT PASSWORD RESET
echo ========================================
echo.

echo Testing reset student password endpoint...
echo.

echo 1. Make sure server is running on port 5000
echo 2. Login as admin first to get token
echo 3. Use admin dashboard to reset password
echo.

echo Manual Testing Steps:
echo --------------------
echo 1. Go to: http://127.0.0.1:5500/login.html
echo 2. Login as admin: ADMIN001 / admin123
echo 3. Go to admin dashboard
echo 4. Find a student in the student table
echo 5. Click "Change Password" button
echo 6. Enter new password and submit
echo.

echo Expected Results:
echo -----------------
echo - Password should be reset successfully
echo - Student should be able to login with new password
echo - Old password should no longer work
echo.

echo API Endpoint Details:
echo --------------------
echo Method: PUT
echo URL: http://localhost:5000/api/admin/reset-student-password
echo Headers: Authorization: Bearer [admin_token]
echo Body: { "studentId": "STU001", "newPassword": "newpassword123" }
echo.

echo Press any key to open admin dashboard for testing...
pause >nul
start http://127.0.0.1:5500/login.html
