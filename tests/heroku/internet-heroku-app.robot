*** Settings ***
Resource     ../../resources/pages/heroku/internet-heroku-app.resource
#Library      Browser


*** Test Cases ***

Testing new page
    Go to the page
    Check pageTitle
    Check page Header

Testing new tab functionalities
    Go to the windows page
    Check pageTitle
    ${previous_pages}    ${new_page}=    Check the 'click here' button
    Validate New Window Redirection    ${new_page}
    Going back to the previous page    ${previous_pages}
