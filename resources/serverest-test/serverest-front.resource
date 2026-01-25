*** Settings ***

Library        Browser
Resource       locators-severest-front.resource




*** Variables ***

${BROWSER}         chromium
${HEADLESS}        ${false}
${BASE_URL}        https://front.serverest.dev/login
${USER_EMAIL}      juppuddoimmagre-7376@yopmail.com
${USER_PASSWORD}   123456



*** Keywords ***

open browser
    New Browser    browser=${BROWSER}
        ...        headless=${HEADLESS}
    New Context    viewport={"width": 1200, "height":800 }

Go to the page URL
    New Page    url=${BASE_URL}

fill login fields
    Click        selector=${EMAIL_FIELD}
    Type Text    selector=${EMAIL_FIELD}            txt=${USER_EMAIL}
    Type Text    selector=${PASSWORD_FIELD}         txt=${USER_PASSWORD}
    

Click on the "entrar" button
    Click    selector=${ENTRAR_BUTTON}


Search for an item 
    Wait For Elements State    selector=${SEARCH_FILTER}         state=visible
    Click                      selector=${SEARCH_FILTER}
    Type Text                  selector=${SEARCH_FILTER}        txt= Produto Qualquer
    Click                      selector=${SEARCH_BTUN}
      
Get product name
    Click        selector=${PRODUCT_NAME_TAB}

Click on "Cadastrar" button
    Click        selector=${CADASTRAR_BUTTON}
Insert new user data
    
    Fill Text    selector=${CADASTRAR_NOME}     txt=TESTER DA SILVA
    Fill Text    selector=${CADASTRAR_EMAIL}    txt=${USER_EMAIL}
    Fill Text    selector=${CADASTAR_SENHA}     txt=${USER_PASSWORD}
    Click        selector=${FINISH_CADASTRO_BUTTON}
    Sleep    time_=5s
   
    


    

        
    