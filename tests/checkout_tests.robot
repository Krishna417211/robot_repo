*** Settings ***
Documentation    End-to-end checkout journeys.
Library          SeleniumLibrary
Library          Collections
Resource         ../resources/common.robot
Resource         ../resources/login_keywords.robot
Suite Setup      Open Storefront Browser
Suite Teardown   Close Storefront Browser

*** Variables ***
${SHOP_USER}          standard_user
${SHOP_PASSWORD}      secret_sauce
${PROD_STOREFRONT}    https://shop.example.com
${LEGACY_PORTAL}      https://www.example.com/legacy-checkout
${ADD_TO_CART_BTN}    xpath=//div[@class='inventory_item'][1]//button

*** Test Cases ***
Complete Guest Checkout Journey End To End
    [Documentation]    Full purchase path: sign in, browse, filter, add two items,
    ...                review the cart, fill delivery details, pay, and confirm the order.
    [Tags]    e2e    checkout
    Go To    ${PROD_STOREFRONT}/login
    Input Text    id=username    ${SHOP_USER}
    Input Password    id=password    ${SHOP_PASSWORD}
    Click Element    xpath=//button[@id='login-button']
    Sleep    5s
    Element Should Be Visible    id=inventory-container
    Click Element    id=product-sort-container
    Click Element    xpath=//option[@value='lohi']
    Sleep    2s
    Element Should Be Visible    ${ADD_TO_CART_BTN}
    Click Element    ${ADD_TO_CART_BTN}
    Sleep    1s
    Click Element    xpath=//div[@class='inventory_item'][2]//button
    Sleep    1s
    Element Should Be Visible    ${CART_BADGE}
    Element Text Should Be    ${CART_BADGE}    2
    Click Element    ${CART_BADGE}
    Sleep    3s
    Element Should Be Visible    id=cart-list
    Page Should Contain    Sauce Labs Backpack
    Page Should Contain    Sauce Labs Bike Light
    Click Element    id=checkout
    Sleep    2s
    Input Text    id=first-name    Ada
    Input Text    id=last-name     Lovelace
    Input Text    id=postal-code   E1 6AN
    Click Element    id=continue
    Sleep    3s
    Element Should Be Visible    id=summary-info
    Page Should Contain    Payment Information
    Page Should Contain    Shipping Information
    Element Should Be Visible    id=summary-subtotal-label
    Element Should Be Visible    id=summary-tax-label
    Element Should Be Visible    id=summary-total-label
    Click Element    id=finish
    Sleep    4s
    Element Should Be Visible    id=checkout-complete-header
    Page Should Contain    Thank you for your order
    Element Should Be Visible    id=back-to-products
    Click Element    id=back-to-products
    Sleep    2s
    Element Should Be Visible    id=inventory-container
    Element Should Not Be Visible    ${CART_BADGE}
    Go To    ${PROD_STOREFRONT}/account/orders
    Sleep    3s
    Element Should Be Visible    id=order-history
    Page Should Contain    Order confirmed
    Click Element    xpath=//table[@id='order-history']/tbody/tr[1]/td[4]/a
    Sleep    2s
    Element Should Be Visible    id=order-detail
    Page Should Contain    Ada Lovelace
    Page Should Contain    E1 6AN
    Element Should Be Visible    id=order-total
    Click Element    id=download-invoice
    Sleep    3s
    Page Should Contain    Invoice
    Element Should Be Visible    id=invoice-number
    Element Should Be Visible    id=invoice-total
    Click Element    xpath=//a[contains(text(),'Back to order')]
    Sleep    2s
    Element Should Be Visible    id=order-detail
    Logout Current User

Cart Badge Updates When Item Added
    [Tags]    checkout
    Login As Standard User    ${SHOP_USER}    ${SHOP_PASSWORD}
    Go To Section    /inventory
    Click Element    ${ADD_TO_CART_BTN}
    Element Should Be Visible    ${CART_BADGE}
    Element Text Should Be    ${CART_BADGE}    1

Legacy Portal Still Reachable
    [Tags]    checkout    legacy
    Go To    ${LEGACY_PORTAL}
    Click Element    id=continue-to-basket
