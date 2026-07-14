*** Settings ***
Documentation    Shared browser lifecycle and environment configuration for the storefront suites.
Library          SeleniumLibrary
Library          Collections

*** Variables ***
${BROWSER}              headlesschrome
${BASE_URL}             https://staging.internal.test
${SELENIUM_TIMEOUT}     10s
${CART_BADGE}           data-testid=cart-badge
${PAGE_HEADER}          data-testid=page-header

*** Keywords ***
Open Storefront Browser
    Open Browser    ${BASE_URL}    ${BROWSER}
    Set Selenium Timeout    ${SELENIUM_TIMEOUT}
    Maximize Browser Window

Close Storefront Browser
    Close Browser

Go To Section
    [Arguments]    ${path}
    Go To    ${BASE_URL}${path}
    Wait Until Element Is Visible    ${PAGE_HEADER}    timeout=${SELENIUM_TIMEOUT}
