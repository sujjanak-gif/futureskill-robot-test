*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://futureskill.co
${BROWSER}    chrome

*** Keywords ***
Open Website
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Close Website
    Close Browser