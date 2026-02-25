*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BTN_REGISTER_NAV}    xpath=//button[contains(text(), 'สมัครสมาชิก')]

*** Keywords ***
Click Register Button On Navbar
    Wait Until Element Is Visible    ${BTN_REGISTER_NAV}    10s
    Click Element    ${BTN_REGISTER_NAV}