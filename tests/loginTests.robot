*** Settings ***
Library    SeleniumLibrary
Resource   ../Resources/Login.robot
Test Setup    Open Browser To Application
Test Teardown    Close Browser

*** Test Cases ***
Login To Application Test
    [Tags]    smoke    login    regression    admin
    Login To Application
    Close Browser And Copy Files
Adding Employee
    [Tags]    smoke    regression    addEmployee
    Login To Application
    Add Employee
    Close Browser And Copy Files

Gender Selection
    [Tags]    regression    GenderSelection
    Login To Application
    Add Employee
    Select Gender Radiobutton
    Close Browser And Copy Files

Handling Dropdowns And List
    [Tags]    regression    DropdownValidation 
    Login To Application
    Add Employee
    Select Gender Radiobutton
    dropdowns and lists
    Get Sub Unit Dropdown Values
    Close Browser And Copy Files

Close Browser And Copy Files
    [Tags]    smoke    regression    admin
    Login To Application
    Close Browser And Copy Files