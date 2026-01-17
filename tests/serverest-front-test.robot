*** Settings ***
Resource     serverest-front.resource
Library      Browser


*** Test Cases ***

Successful login on server rest front
    open browser
    Go to the page URL
    fill login fields
    Click on the "entrar" button

Utilizing the search filter
    open browser
    Go to the page URL
    fill login fields
    Click on the "entrar" button
    Search for an item

Product interaction
    open browser
    Go to the page URL
    fill login fields
    Click on the "entrar" button
    Get product name


    