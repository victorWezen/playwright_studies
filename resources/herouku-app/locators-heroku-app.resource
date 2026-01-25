*** Settings ***
Library      Browser


*** Variables ***
${BROWSER}             chromium
${HEADLESS}            ${false}
${URL}                 https://the-internet.herokuapp.com
${PAGE_HEADER}         .heading
${CLICK_HERE_BUTTON}   a:nth-child(2)


