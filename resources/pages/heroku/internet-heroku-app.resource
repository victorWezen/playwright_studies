*** Settings ***
Resource     locators-heroku-app.resource
Library      Browser


*** Keywords ***

Go to the page
        New Browser    browser=${BROWSER}
        ...            headless=${HEADLESS}
        New Context    viewport={"width": 1200, "height":800 }
        New Page       ${URL}

Check pageTitle   
    Get Title    equal    The Internet

Check page Header
    Get Text    ${PAGE_HEADER}        contains    Welcome to the-internet

Go to the windows page
    New Browser    browser=${BROWSER}
    ...            headless=${HEADLESS}
    New Context    viewport={"width": 1200, "height":800 }
    New Page       ${URL}/windows

Check the 'click here' button
    Wait For Elements State    ${CLICK_HERE_BUTTON}    visible
    Get Url    should be    ${URL}/windows
    ${pages_before}=    Get Page Ids
    Click    ${CLICK_HERE_BUTTON}
    ${pages_after}=     Get Page Ids
    ${new_page}=        Set Variable    ${pages_after}[-1]
    RETURN    ${pages_before}    ${new_page}


Validate New Window Redirection
    [Arguments]    ${new_page}
    Switch Page    ${new_page}
    Wait For Load State    load
    #Get Url     should be    ${URL}/windows/new
    Get Text    h3    ==    Opening a new window


Going back to the previous page
    [Arguments]    ${previous_pages}
    Switch Page    ${previous_pages}[0]
    Wait For Load State    load
    Get Url    should be    ${URL}/windows


