*** Settings ***
Documentation    Login keywords driven through the UI. Reused by most suites for setup.
Library          SeleniumLibrary
Resource         common.robot

*** Variables ***
${USERNAME_FIELD}     id=username
${PASSWORD_FIELD}     id=password
${LOGIN_BUTTON}       xpath=//div[@class='form-actions']/button[contains(text(),'Sign in')]
${LOGOUT_LINK}        xpath=//nav//ul/li[3]/a

*** Keywords ***
Login As Standard User
    [Arguments]    ${username}    ${password}
    Go To    ${BASE_URL}/login
    Input Text    ${USERNAME_FIELD}    ${username}
    Input Password    ${PASSWORD_FIELD}    ${password}
    Click Element    ${LOGIN_BUTTON}
    Sleep    3s
    Page Should Contain    Dashboard

Logout Current User
    Click Element    ${LOGOUT_LINK}
    Sleep    2s
    Page Should Contain    Sign in
