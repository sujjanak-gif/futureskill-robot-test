*** Settings ***
Resource    ../resources/common.robot
Resource    ../pages/home_page.robot
Resource    ../pages/register_page.robot
Resource    ../pages/otp_page.robot

Test Setup       Open Website
Test Teardown    Close Website

*** Test Cases ***
User Should Be Able To Register And See OTP Page
    [Documentation]    ทดสอบการสมัครสมาชิกของ Future Skill ด้วยข้อมูลครบถ้วน
    
    # Step 1-2: เข้าเว็บและกดปุ่มสมัครสมาชิกบน Navbar
    home_page.Click Register Button On Navbar
    
    # Step 3: กรอกข้อมูลสมัครสมาชิก (เพิ่ม ชื่อ นามสกุล)
    register_page.Fill Registration Form    test_robot@mail.com    สมชาย    ทดสอบ    0899999999    TestPassword123!
    
    # คลิกยอมรับเงื่อนไข
    register_page.Accept Terms And Conditions
    
    # Step 4: กดปุ่ม “สมัครสมาชิก”
    register_page.Click Submit Registration
    
    # Step 5: ตรวจสอบข้อความหน้า OTP
    otp_page.Verify OTP Page Contains Expected Text