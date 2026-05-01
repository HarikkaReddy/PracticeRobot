*** Settings ***
Library           SeleniumLibrary
#Library           ../Resources/ExcelReader.py
Resource          ../Resources/Login.robot
Resource          ../Resources/Variables.robot
Library        ExcelLibrary 


Suite Setup       Initialize Test Data And Open Browser
Suite Teardown    Close Browser



*** Test Cases ***
Login With Excel Data
    [Tags]    regression    multiuser    orangehrm
    [Documentation]    Login with multiple credentials from Excel file
    FOR    ${credential}    IN    @{TEST_DATA}
        Login With Multiple Credentials    ${credential}[username]    ${credential}[password]    ${credential}[expected]
    END


