*** Settings ***
Library      Browser
Resource     ../../resources/pages/heroku/form-validation.resource
Resource     ../../variables/form_validation_data.robot
Test Setup       Open Form Validation Page
Test Teardown    Close Browser


*** Test Cases ***
TC001_Submit Valid Form Shows Success Message
    [Documentation]    Submits a fully valid form with a unique username and verifies the success message is rendered.
    [Tags]    smoke    functional    integration    frontend    form-validation
    ${username}=    Generate Unique Username
    Fill Valid Form Data    username=${username}
    Submit Form
    Result Should Show    ${MSG_ACCOUNT_CREATED} ${username}
    Submit Button Should Be Enabled

TC002_Reserved Username Tomsmith Shows Server Error
    [Documentation]    Submits a valid form using the reserved username tomsmith and verifies the server-side username error.
    [Tags]    functional    negative    integration    frontend    form-validation
    Fill Valid Form Data    username=${RESERVED_USERNAME_TOMSMITH}
    Submit Form
    Field Error Should Show    ${USERNAME_ERROR}    ${MSG_USERNAME_TAKEN}
    Field Should Be Marked Invalid    ${USERNAME_INPUT}
    Result Should Show    ${MSG_FIX_ERRORS}
    Submit Button Should Be Enabled

TC003_Reserved Username Admin Shows Server Error
    [Documentation]    Submits a valid form using the reserved username admin and verifies the server-side username error.
    [Tags]    functional    negative    integration    frontend    form-validation
    Fill Valid Form Data    username=${RESERVED_USERNAME_ADMIN}
    Submit Form
    Field Error Should Show    ${USERNAME_ERROR}    ${MSG_USERNAME_TAKEN}
    Field Should Be Marked Invalid    ${USERNAME_INPUT}
    Result Should Show    ${MSG_FIX_ERRORS}
    Submit Button Should Be Enabled

TC004_Empty Required Fields Block Submission
    [Documentation]    Attempts to submit an empty form and verifies native browser validation blocks submission for required fields.
    [Tags]    functional    negative    edge    frontend    form-validation
    Submit Form
    Field Should Be Invalid    ${USERNAME_INPUT}    valueMissing
    Field Should Be Invalid    ${EMAIL_INPUT}    valueMissing
    Field Should Be Invalid    ${PASSWORD_INPUT}    valueMissing
    Field Should Be Invalid    ${TERMS_CHECKBOX}    valueMissing
    Form Should Not Be Submitted

TC005_Password Shorter Than Eight Is Blocked By Browser
    [Documentation]    Enters a 7-character password and verifies native minlength validation blocks submission.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data
    Fill Text    ${PASSWORD_INPUT}    ${SHORT_PASSWORD_7}
    Submit Form
    Field Should Be Invalid    ${PASSWORD_INPUT}    tooShort
    Form Should Not Be Submitted

TC006_Uppercase Username Is Blocked By Pattern
    [Documentation]    Enters an uppercase username and verifies the native pattern validation blocks submission.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data    username=${UPPERCASE_USERNAME}
    Submit Form
    Field Should Be Invalid    ${USERNAME_INPUT}    patternMismatch
    Form Should Not Be Submitted

TC007_Two Character Username Is Blocked
    [Documentation]    Enters a 2-character username and verifies native minlength validation blocks submission.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data    username=${TWO_CHAR_USERNAME}
    Submit Form
    Field Should Be Invalid    ${USERNAME_INPUT}    tooShort
    Form Should Not Be Submitted

TC008_Malformed Email Is Blocked
    [Documentation]    Enters a malformed email address and verifies native email type validation blocks submission.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data
    Fill Text    ${EMAIL_INPUT}    ${MALFORMED_EMAIL}
    Submit Form
    Field Should Be Invalid    ${EMAIL_INPUT}    typeMismatch
    Form Should Not Be Submitted

TC009_Age Outside Range Is Blocked
    [Documentation]    Verifies age values outside the allowed range are blocked by native min/max validation without reloading.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data
    Fill Text    ${AGE_INPUT}    ${AGE_BELOW_MIN}
    Submit Form
    Field Should Be Invalid    ${AGE_INPUT}    rangeUnderflow
    Form Should Not Be Submitted
    Fill Text    ${AGE_INPUT}    ${AGE_ABOVE_MAX}
    Submit Form
    Field Should Be Invalid    ${AGE_INPUT}    rangeOverflow
    Form Should Not Be Submitted

TC010_Invalid Website URL Is Blocked
    [Documentation]    Enters an invalid URL in the website field and verifies native URL validation blocks submission.
    [Tags]    functional    negative    edge    frontend    form-validation
    Fill Valid Form Data
    Fill Text    ${WEBSITE_INPUT}    ${INVALID_WEBSITE}
    Submit Form
    Field Should Be Invalid    ${WEBSITE_INPUT}    typeMismatch
    Form Should Not Be Submitted

TC011_Minimum Boundaries Are Accepted
    [Documentation]    Submits the form with minimum accepted boundary values and verifies successful account creation.
    [Tags]    functional    edge    integration    frontend    form-validation
    Fill Text    ${USERNAME_INPUT}    ${MIN_USERNAME_3}
    Fill Text    ${EMAIL_INPUT}    ${VALID_EMAIL}
    Fill Text    ${AGE_INPUT}    ${AGE_MIN}
    Fill Text    ${WEBSITE_INPUT}    ${EMPTY}
    Fill Text    ${PASSWORD_INPUT}    ${MIN_PASSWORD_8}
    Check Checkbox    ${TERMS_CHECKBOX}
    Submit Form
    Result Should Show    ${MSG_ACCOUNT_CREATED} ${MIN_USERNAME_3}
    Submit Button Should Be Enabled

TC012_Maximum Boundaries Are Accepted
    [Documentation]    Submits the form with maximum accepted boundary values and verifies successful account creation.
    [Tags]    functional    edge    integration    frontend    form-validation
    Fill Text    ${USERNAME_INPUT}    ${MAX_USERNAME_20}
    Fill Text    ${EMAIL_INPUT}    ${VALID_EMAIL}
    Fill Text    ${AGE_INPUT}    ${AGE_MAX}
    Fill Text    ${WEBSITE_INPUT}    ${VALID_WEBSITE}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Check Checkbox    ${TERMS_CHECKBOX}
    Submit Form
    Result Should Show    ${MSG_ACCOUNT_CREATED} ${MAX_USERNAME_20}
    Submit Button Should Be Enabled

TC013_Website Is Optional
    [Documentation]    Submits a valid form without a website value and verifies the optional field does not block success.
    [Tags]    functional    integration    frontend    form-validation
    ${username}=    Generate Unique Username
    Fill Text    ${USERNAME_INPUT}    ${username}
    Fill Text    ${EMAIL_INPUT}    ${VALID_EMAIL}
    Fill Text    ${AGE_INPUT}    ${AGE_MIN}
    Fill Text    ${WEBSITE_INPUT}    ${EMPTY}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Check Checkbox    ${TERMS_CHECKBOX}
    Submit Form
    Result Should Show    ${MSG_ACCOUNT_CREATED} ${username}
    Submit Button Should Be Enabled

TC014_Username Maxlength Attribute Is Twenty
    [Documentation]    Verifies the username input exposes the expected maxlength attribute value of 20.
    [Tags]    functional    edge    frontend    form-validation
    ${maxlength}=    Get Attribute    ${USERNAME_INPUT}    maxlength
    Should Be Equal    ${maxlength}    20
