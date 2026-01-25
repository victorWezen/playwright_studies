*** Settings ***
Resource     ../resources/herouku-app/internet-heroku-app.resource
Library      Browser


*** Test Cases ***

Testing new page
    Go to the page
    Check pageTitle
    Check page Header