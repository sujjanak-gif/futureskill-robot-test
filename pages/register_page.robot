*** Settings ***
Library    SeleniumLibrary

*** Variables ***
# ลองใช้ XPath อ้างอิงจาก placeholder ที่แสดงในหน้าจอ
${INPUT_EMAIL}               xpath=//input[@placeholder='อีเมล']
${INPUT_FIRSTNAME}           xpath=//input[@placeholder='ชื่อ']
${INPUT_LASTNAME}            xpath=//input[@placeholder='นามสกุล']
${INPUT_PHONE}               xpath=//input[@placeholder='เบอร์โทรศัพท์']
${INPUT_PASSWORD}            xpath=//input[@placeholder='รหัสผ่าน']
${INPUT_CONFIRM_PASSWORD}    xpath=//input[@placeholder='ยืนยันรหัสผ่าน']

# Checkbox ยอมรับเงื่อนไข (อาจจะต้องหา Locator ที่แม่นยำขึ้นหากอันนี้ใช้ไม่ได้)
${CHECKBOX_TERMS}            xpath=//input[@type='checkbox']

# ปุ่มสมัครสมาชิก (ปุ่มสีม่วงด้านล่าง)
${BTN_SUBMIT_REG}            xpath=//button[contains(text(), 'สมัครสมาชิก')]

*** Keywords ***
Fill Registration Form
    [Arguments]    ${email}    ${firstname}    ${lastname}    ${phone}    ${password}
    Wait Until Element Is Visible    ${INPUT_EMAIL}    10s
    
    # กรอกข้อมูลทั่วไป
    Input Text    ${INPUT_EMAIL}       ${email}
    Input Text    ${INPUT_FIRSTNAME}   ${firstname}
    Input Text    ${INPUT_LASTNAME}    ${lastname}
    Input Text    ${INPUT_PHONE}       ${phone}
    
    # กรอกรหัสผ่านและยืนยันรหัสผ่าน
    Input Text    ${INPUT_PASSWORD}            ${password}
    Input Text    ${INPUT_CONFIRM_PASSWORD}    ${password}

Accept Terms And Conditions
    # เลื่อนหน้าจอลงมาเล็กน้อยเผื่อปุ่มโดนบัง แล้วคลิก Checkbox
    Scroll Element Into View    ${CHECKBOX_TERMS}
    Select Checkbox             ${CHECKBOX_TERMS}

Click Submit Registration
    Click Element    ${BTN_SUBMIT_REG}