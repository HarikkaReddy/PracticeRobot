
*** Settings ***
Library    SeleniumLibrary
Resource     ../Resources/Variables.robot
Library    Process
Library    Collections
Library           ../Resources/ExcelReader.py



*** Keywords ***
Open Browser To Application
    Open Browser    ${URL}    ${BROWSER}
    Wait Until Element Is Visible    ${text}    10s
    Title Should Be    OrangeHRM
Login To Application

    Capture Page Screenshot    ${OUTPUT_DIR}${/}login_page.png
    Log To Console    OutputDirectory: ${OUTPUT_DIR}${/}
    Input Text    ${text}    ${USERNAME}
    Input Text    ${passwordText}    ${PASSWORD}
    Click Button    ${Login}
    Wait Until Page Contains Element    xpath=(//h6[normalize-space()='Dashboard'])[1]    30s
    Element Should Be Visible    xpath=(//h6[normalize-space()='Dashboard'])[1]

Add Employee
    Click Element    ${PIM}
    Wait Until Element Is Visible    ${Add Employee}    20s
    Click Element    ${Add Employee}
    Wait Until Element Is Visible    ${firstname}    20s
    Wait Until Element Is Enabled    ${firstname}
    Input Text    ${firstname}    Joseph
    Input Text    ${lastname}    Darwin
    Input Text    ${Employee ID}    55565

    Scroll Element Into View    ${save}

    Sleep    20s
    Click Button    ${save}
    # Wait for loader to appear (optional but good)

    Wait Until Element Is Visible    ${popup}
    ${popup_text}=    Get Text    ${popUpText}     #xpath=//div[contains(@class,'oxd-toast-content')]//p
    Should Be Equal    ${popup_text}    Success
    Log To Console    Returning: ${popup_text}
Get Gender Locator
    [Arguments]    ${gender}
    ${locator}=    Set Variable    xpath=//label[normalize-space()='${gender}']  #xpath=//label[.='${gender}']
    Log To Console    Returning: ${locator}
    RETURN     ${locator}
Get Gender Class
    ${class}=    Get Element Attribute     xpath=//label[normalize-space()='${gender}']//span    class
     Log To Console    Returning: ${class}
Select Gender Radiobutton
    sleep    20s
    Wait Until Element Is Visible    ${personalDetails_title}
    Capture Page Screenshot    ${OUTPUT_DIR}${/}personalDetails_page.png
    Wait Until Element Is Visible    ${Gender}    20s
    Element Should Be Visible    ${Female_Radio}    15s
    Sleep    2s
    ${radio}=    Get Gender Locator    Female
    Click Element    ${radio}


dropdowns and lists
    Click Element    ${PIM}
    Wait Until Element Is Visible    ${Employee_List} 
    Click Element    ${Employee_List}
    sleep    10s
    Click Element    xpath=(//label[normalize-space()='Sub Unit']/ancestor::div[contains(@class,'oxd-input-group')]//div[contains(@class,'oxd-select-text--after')])
    sleep    15s
    Click Element    xpath=//span[text()='Administration']
    #Select From List By Label    Sub Unit    Administration
    sleep    10s
    #Select From List By Index    Sub Unit    5
    # Get all option elements


Close Browser And Copy Files
    Copy Allure Files
    Close Browser


Get Sub Unit Dropdown Values
    sleep    2s
    # Click dropdown
    Click Element    xpath=(//label[normalize-space()='Sub Unit']/ancestor::div[contains(@class,'oxd-input-group')]//div[contains(@class,'oxd-select-text--after')])

    Wait Until Element Is Visible    xpath=//div[@role='listbox']
    # Create empty list
    @{dropdown_values}=    Create List
    # Get all elements
    ${elements}=    Get WebElements    xpath=//div[@role='listbox']//div[@role='option']//span
    Log    ${elements}
    FOR    ${el}    IN    @{elements}
        ${text}=    Get Text    ${el}
        Append To List    ${dropdown_values}    ${text}
    END
    Log List    ${dropdown_values}

Copy Allure Files
    Run Process    python    copy_file.py     ${OUTPUT_DIR}

    #Library    ProcessCopy Directory    ${OUTPUT_DIR}   output/allure

Initialize Test Data And Open Browser
    ${data}=    Read Excel Data    ${EXCEL_FILE}    ${SHEET_NAME}
    Set Suite Variable    ${TEST_DATA}    ${data}
    Open Browser    ${URL}    ${BROWSER}
    Sleep    3s
    Wait Until Element Is Visible    ${text}    15s
    Title Should Be    OrangeHRM
    Log To Console    Browser opened and ready for login tests

Login With Multiple Credentials
    [Arguments]    ${username}    ${password}    ${expected}
    Log To Console    Testing login with: ${username} | ${password} | Expected: ${expected}
    sleep    5s
    # Clear username field and enter new username
    Press Keys    ${text}    CTRL+A+BACKSPACE
    Clear Element Text    ${text}
    Input Text    ${text}    ${username}    clear=True
    sleep    5s
    # Clear password field and enter new password

    Press Keys    ${passwordText}    CTRL+A+BACKSPACE
    Clear Element Text    ${passwordText}
    Input Text    ${passwordText}     ${password}   clear=True


    # Click login button
    Click Button    ${Login}
    Sleep    2s

    # Verify result based on expected value
    Run Keyword If    '${expected}' == 'Success'    Verify Successful Login    ELSE    Verify Failed Login

    Log To Console    Login test completed for ${username}

Verify Successful Login
    Sleep    2s
    Element Should Be Visible    xpath=(//h6[normalize-space()='Dashboard'])[1]
    Capture Page Screenshot    ${OUTPUT_DIR}${/}successful_login.png
    Go Back
    Sleep    2s
    Wait Until Element Is Visible    ${text}


Verify Failed Login
    Title Should Be    OrangeHRM
    Element Should Not Be Visible       xpath=(//h6[normalize-space()='Dashboard'])[1]
    Capture Page Screenshot    ${OUTPUT_DIR}${/}failed_login.png
    # Navigate back to login page for next iteration
    Initialize Test Data And Open Browser
    Sleep    2s
    #Close Browse