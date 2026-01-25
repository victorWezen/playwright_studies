*** Settings ***
Resource     ../resources/serverest-test/serverest-front.resource
Library      Browser


*** Test Cases ***
Create user
    open browser
    Go to the page URL
    Click on "Cadastrar" button
    Insert new user data
    
    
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


    