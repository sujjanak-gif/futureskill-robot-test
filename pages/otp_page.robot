*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${EXPECTED_OTP_TEXT}    ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์

*** Keywords ***
Verify OTP Page Contains Expected Text
    Wait Until Page Contains    ${EXPECTED_OTP_TEXT}    10s
    Page Should Contain    ${EXPECTED_OTP_TEXT}