*** Settings ***
Documentation     Example Robot Framework test suiteallure
Library    SeleniumLibrary


 
*** Variables ***
${URL}   https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${USERNAME}    Admin
${PASSWORD}    admin123
${BROWSER}     Chrome      
${Login}      xpath=//button[@type='submit']
#add login
${text}      xpath=//input[@placeholder='Username']
${passwordtext}      xpath=//input[@placeholder='Password']
 
${firstname}      xpath=(//input[@placeholder='First Name'])[1]
 
${lastname}      xpath=(//input[@placeholder='Last Name'])[1]
${Employee ID}      xpath=(//input[@class='oxd-input oxd-input--active'])[2]
${PIM}      xpath=(//span[@class='oxd-text oxd-text--span oxd-main-menu-item--name'][normalize-space()='PIM'])[1]
${Add Employee}      xpath=(//a[normalize-space()='Add Employee'])[1]
${save}      xpath=(//button[normalize-space()='Save'])[1]
 
*** Test Cases ***
Login To Application
    Open Browser    ${URL}    ${BROWSER}   
    Wait Until Element Is Visible    ${text}    10s
    Input Text    ${text}    ${USERNAME}
    Input Text    ${passwordtext}    ${PASSWORD}
    Click Button    ${Login}
    Wait Until Page Contains Element    xpath=(//h6[normalize-space()='Dashboard'])[1]    30s
    Element Should Be Visible    xpath=(//h6[normalize-space()='Dashboard'])[1]
    Click Element    ${PIM}
    Wait Until Element Is Visible    ${Add Employee}    10s
    Click Element    ${Add Employee}
    Wait Until Element Is Visible    ${firstname}    10s  
   
    Input Text    ${firstname}    Joseph
    Input Text    ${lastname}    Doe
    Input Text    ${Employee ID}    555555
 
    Click Element    ${save}
   
    #Close Browse