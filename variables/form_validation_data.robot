*** Variables ***
# Reserved usernames (server-side validation)
${RESERVED_USERNAME_TOMSMITH}    tomsmith
${RESERVED_USERNAME_ADMIN}       admin

# Valid baseline data
${VALID_EMAIL}                   qa.user@example.com
${VALID_PASSWORD}                password123
${MIN_PASSWORD_8}                pass1234
${VALID_WEBSITE}                 https://example.com

# Invalid / boundary data
${SHORT_PASSWORD_7}              pass123
${MALFORMED_EMAIL}               not-an-email
${UPPERCASE_USERNAME}            QAUser
${TWO_CHAR_USERNAME}             ab
${MIN_USERNAME_3}                abc
${MAX_USERNAME_20}               abcdefghij1234567890
${AGE_BELOW_MIN}                 17
${AGE_MIN}                       18
${AGE_MAX}                       120
${AGE_ABOVE_MAX}                 121
${INVALID_WEBSITE}               not-a-url

# Expected messages
${MSG_ACCOUNT_CREATED}           Account created for
${MSG_FIX_ERRORS}                Please fix the errors below
${MSG_USERNAME_TAKEN}            Username is already taken
