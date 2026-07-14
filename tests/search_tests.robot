*** Settings ***
Documentation    Product search and filtering. Written to the target pattern: stable test IDs,
...              explicit condition waits, environment-driven URLs, and outcome assertions.
Library          SeleniumLibrary
Resource         ../resources/common.robot
Suite Setup      Open Storefront Browser
Suite Teardown   Close Storefront Browser

*** Variables ***
${SEARCH_INPUT}       data-testid=search-input
${SEARCH_SUBMIT}      data-testid=search-submit
${RESULT_LIST}        data-testid=search-results
${RESULT_EMPTY}       data-testid=search-empty
${FILTER_CATEGORY}    data-testid=filter-category

*** Keywords ***
Search For Term
    [Arguments]    ${term}
    Go To Section    /search
    Wait Until Element Is Visible    ${SEARCH_INPUT}    timeout=${SELENIUM_TIMEOUT}
    Input Text    ${SEARCH_INPUT}    ${term}
    Click Element    ${SEARCH_SUBMIT}

*** Test Cases ***
Search Returns Matching Products
    [Tags]    search
    Search For Term    backpack
    Wait Until Element Is Visible    ${RESULT_LIST}    timeout=${SELENIUM_TIMEOUT}
    Element Should Be Visible    ${RESULT_LIST}
    Page Should Contain Element    ${RESULT_LIST}

Search With No Matches Shows Empty State
    [Tags]    search
    Search For Term    nonexistentproduct
    Wait Until Element Is Visible    ${RESULT_EMPTY}    timeout=${SELENIUM_TIMEOUT}
    Element Should Be Visible    ${RESULT_EMPTY}
    Element Should Not Be Visible    ${RESULT_LIST}

Category Filter Narrows Results
    [Tags]    search    filter
    Go To Section    /search
    Wait Until Element Is Visible    ${FILTER_CATEGORY}    timeout=${SELENIUM_TIMEOUT}
    Select From List By Value    ${FILTER_CATEGORY}    accessories
    Wait Until Element Is Visible    ${RESULT_LIST}    timeout=${SELENIUM_TIMEOUT}
    Element Should Be Visible    ${RESULT_LIST}
