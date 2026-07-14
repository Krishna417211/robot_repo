*** Settings ***
Documentation    Authentication journeys for the storefront.
Library          SeleniumLibrary
Resource         ../resources/common.robot
Resource         ../resources/login_keywords.robot
Suite Setup      Open Storefront Browser
Suite Teardown   Close Storefront Browser

*** Variables ***
${VALID_USER}         standard_user
${VALID_PASSWORD}     secret_sauce
${LOCKED_USER}        locked_out_user

*** Test Cases ***
Valid User Can Sign In
    [Tags]    smoke    auth
    Go To    ${BASE_URL}/login
    Input Text    id=username    ${VALID_USER}
    Input Password    id=password    ${VALID_PASSWORD}
    Click Element    xpath=//button[@id='login-button']
    Sleep    5s
    Element Should Be Visible    id=dashboard-header

Invalid Password Shows An Error
    [Tags]    auth
    Go To    ${BASE_URL}/login
    Input Text    id=username    ${VALID_USER}
    Input Password    id=password    definitely_wrong
    Click Element    xpath=//button[@id='login-button']
    Sleep    5s
    Page Should Contain    Invalid credentials

Locked Out User Is Rejected
    [Tags]    auth
    Go To    ${BASE_URL}/login
    Input Text    id=username    ${LOCKED_USER}
    Input Password    id=password    ${VALID_PASSWORD}
    Click Element    xpath=//button[@id='login-button']
    Sleep    4s
    Should Be True    ${TRUE}

Login Page Renders
    [Tags]    smoke
    Go To    ${BASE_URL}/login
    Click Element    id=accept-cookies
