*** Settings ***
Library      Browser


*** Variables ***
# Browser / page configuration
${BROWSER}                 chromium
${HEADLESS}                ${true}
${URL}                     https://the-internet.herokuapp.com
${FORM_VALIDATION_URL}     ${URL}/form_validation

# Form and action locators
${FORM}                    \#signup
${USERNAME_INPUT}          \#username
${EMAIL_INPUT}             \#email
${AGE_INPUT}               \#age
${WEBSITE_INPUT}           \#website
${PASSWORD_INPUT}          \#password
${TERMS_CHECKBOX}          \#terms
${SUBMIT_BUTTON}           \#signup button[type=submit]

# Result and error locators
${RESULT}                  \#result
${USERNAME_ERROR}          \#username-error
${EMAIL_ERROR}             \#email-error
${AGE_ERROR}               \#age-error
${WEBSITE_ERROR}           \#website-error
${PASSWORD_ERROR}          \#password-error
${TERMS_ERROR}             \#terms-error

# Locator -> validation mapping (comments)
# ${USERNAME_INPUT}  : required, minlength=3, maxlength=20, pattern="[a-z0-9]+"; server reserves "tomsmith"/"admin"
# ${EMAIL_INPUT}     : type=email, required
# ${AGE_INPUT}       : type=number, min=18, max=120, optional
# ${WEBSITE_INPUT}   : type=url, optional
# ${PASSWORD_INPUT}  : required, minlength=8
# ${TERMS_CHECKBOX}  : required checkbox (must be accepted)
# ${SUBMIT_BUTTON}   : submits the form ("Create account")
# ${RESULT}          : role=status; shows JSON success/error message rendered by JS
# ${USERNAME_ERROR}  : server-side username error span
# ${EMAIL_ERROR}     : server-side email error span
# ${AGE_ERROR}       : server-side age error span
# ${WEBSITE_ERROR}   : server-side website error span
# ${PASSWORD_ERROR}  : server-side password error span
# ${TERMS_ERROR}     : server-side terms error span
