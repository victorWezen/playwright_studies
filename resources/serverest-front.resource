*** Settings ***

Library        Browser
Resource        locators-severest-front.resource


*** Variables ***

${BROWSER}     chromium
${HEADLESS}    ${false}
${BASE_URL}    https://front.serverest.dev/login


*** Keywords ***

open browser
    New Browser    browser=${BROWSER}
        ...        headless=${HEADLESS}
    New Context    viewport={"width": 1200, "height":800 }

Go to the page URL
    New Page    url=${BASE_URL}

fill login fields
    Click    selector=${EMAIL_FIELD}
    Type Text    selector=${EMAIL_FIELD}    txt=joaowezen@gmail.com
    Type Text    selector=${PASSWORD_FIELD}    txt=souza1020
    Sleep    time_=5s

Click on the "entrar" button
    Click    selector=${ENTRAR_BUTTON}
    Sleep    time_=5s

Search for an item
    Click    selector=${SEARCH_FILTER}
    Type Text    selector=${SEARCH_FILTER}    txt= Produto Qualquer
    Click    selector=${SEARCH_BTUN}
    Sleep    time_=5s

Get product name
    Click    selector=${PRODUCT_NAME_TAB}

    

        
    