*** Settings ***
Resource     locators-form-validation.resource
Resource     ../../../variables/form_validation_data.robot
Library      Browser


*** Keywords ***
Open Form Validation Page
    New Browser    browser=${BROWSER}    headless=${HEADLESS}
    New Context    viewport={"width": 1200, "height": 800}
    New Page    ${FORM_VALIDATION_URL}
    Set Browser Timeout    20s
    Wait For Elements State    ${SUBMIT_BUTTON}    visible

Generate Unique Username
    ${epoch}=    Get Time    epoch
    ${username}=    Catenate    SEPARATOR=    qa    ${epoch}
    RETURN    ${username}

Fill Valid Form Data
    [Arguments]    ${username}=${EMPTY}
    IF    '${username}' == '${EMPTY}'
        ${final_username}=    Generate Unique Username
    ELSE
        ${final_username}=    Set Variable    ${username}
    END
    Fill Text    ${USERNAME_INPUT}    ${final_username}
    Fill Text    ${EMAIL_INPUT}    ${VALID_EMAIL}
    Fill Text    ${AGE_INPUT}    ${AGE_MIN}
    Fill Text    ${WEBSITE_INPUT}    ${VALID_WEBSITE}
    Fill Text    ${PASSWORD_INPUT}    ${VALID_PASSWORD}
    Check Checkbox    ${TERMS_CHECKBOX}
    RETURN    ${final_username}

Submit Form
    Click    ${SUBMIT_BUTTON}

Field Should Be Invalid
    [Arguments]    ${selector}    ${expected_reason}
    ${result}=    Evaluate JavaScript    ${selector}    (el) => {
    ...    const v = el.validity;
    ...    const reasons = ['valueMissing','typeMismatch','patternMismatch','tooShort','tooLong','rangeUnderflow','rangeOverflow','badInput','customError'];
    ...    const reason = reasons.find((name) => v[name]) || (v.valid ? 'valid' : 'unknown');
    ...    return { reason: reason, message: el.validationMessage || '', valid: v.valid };
    ...    }
    Should Be Equal    ${result}[reason]    ${expected_reason}
    Should Not Be Empty    ${result}[message]

Field Should Be Valid
    [Arguments]    ${selector}
    ${result}=    Evaluate JavaScript    ${selector}    (el) => {
    ...    const v = el.validity;
    ...    const reasons = ['valueMissing','typeMismatch','patternMismatch','tooShort','tooLong','rangeUnderflow','rangeOverflow','badInput','customError'];
    ...    const reason = reasons.find((name) => v[name]) || (v.valid ? 'valid' : 'unknown');
    ...    return { reason: reason, message: el.validationMessage || '', valid: v.valid };
    ...    }
    Should Be Equal    ${result}[reason]    valid
    Should Be True    ${result}[valid]

Form Should Not Be Submitted
    ${result_text}=    Evaluate JavaScript    ${RESULT}    (el) => (el.textContent || '').trim()
    Should Be Empty    ${result_text}
    Wait For Elements State    ${SUBMIT_BUTTON}    enabled

Result Should Show
    [Arguments]    ${expected}
    Wait Until Keyword Succeeds    20x    0.5s    Get Text    ${RESULT}    contains    ${expected}

Field Error Should Show
    [Arguments]    ${selector}    ${expected}
    Wait Until Keyword Succeeds    20x    0.5s    Get Text    ${selector}    contains    ${expected}

Field Should Be Marked Invalid
    [Arguments]    ${selector}
    ${aria_invalid}=    Get Attribute    ${selector}    aria-invalid
    Should Be Equal    ${aria_invalid}    true

Submit Button Should Be Enabled
    Wait For Elements State    ${SUBMIT_BUTTON}    enabled
