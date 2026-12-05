*** Settings ***
Library    Browser
Library    OperatingSystem
Resource    ../../../resources/pages/saucedemo/saucedemo_locators.robot
Resource    ../../../variables/saucedemo_credentials.robot

*** Test Cases ***
TC001_Login With Valid Credentials - Standard User
    [Documentation]    Verify that a standard user can log in successfully with valid credentials.
    [Tags]    smoke    login    positive    frontend
    New Page    ${LOGIN_URL}
    Fill Text    ${USERNAME_INPUT}    ${VALID_USER}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${PRODUCTS_HEADER}    state=visible
    ${url}=    Get Url
    Should Contain    ${url}    /inventory.html
    ${page_text}=    Get Text    ${PRODUCTS_HEADER}
    Should Contain    ${page_text}    Products
    Wait For Elements State    ${SHOPPING_CART_LINK}    state=visible

TC002_Login With Invalid Credentials - Locked Out User
    [Documentation]    Verify that a locked out user is denied access with an error message.
    [Tags]    login    negative    frontend
    New Page    ${LOGIN_URL}
    Fill Text    ${USERNAME_INPUT}    ${LOCKED_USER}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${ERROR_MESSAGE}    state=visible
    ${error_text}=    Get Text    ${ERROR_MESSAGE}
    Should Contain    ${error_text}    locked out

TC003_Login With Invalid Credentials - Wrong Password
    [Documentation]    Verify that an incorrect password produces an error message.
    [Tags]    login    negative    frontend
    New Page    ${LOGIN_URL}
    Fill Text    ${USERNAME_INPUT}    ${VALID_USER}
    Fill Text    ${PASSWORD_INPUT}    ${INVALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${ERROR_MESSAGE}    state=visible
    ${error_text}=    Get Text    ${ERROR_MESSAGE}
    Should Contain    ${error_text}    Username and password do not match any user in this service

TC004_Login With Empty Username
    [Documentation]    Verify that submitting login with an empty username produces a validation error.
    [Tags]    login    negative    frontend
    New Page    ${LOGIN_URL}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${ERROR_MESSAGE}    state=visible
    ${error_text}=    Get Text    ${ERROR_MESSAGE}
    Should Contain    ${error_text}    Username is required

TC005_Login With Empty Password
    [Documentation]    Verify that submitting login with an empty password produces a validation error.
    [Tags]    login    negative    frontend
    New Page    ${LOGIN_URL}
    Fill Text    ${USERNAME_INPUT}    ${VALID_USER}
    Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${ERROR_MESSAGE}    state=visible
    ${error_text}=    Get Text    ${ERROR_MESSAGE}
    Should Contain    ${error_text}    Password is required

*** Keywords ***
Open Browser To Login Page
    [Documentation]    Opens a new browser navigated to the SauceDemo login page.
    New Browser    browser=chromium    headless=False
    New Page    ${LOGIN_URL}
