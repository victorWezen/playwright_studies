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
    Sleep        time_=5s
    
Check page Header
    Get Text    ${PAGE_HEADER}        contains    Welcome to the-internet
