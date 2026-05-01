*** Settings ***

Library    SeleniumLibrary

*** Variables ***
${URL}   https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${VideoURL}            https://www.youtube.com/watch?v=4_m3HsaNwOE&list=PLhW3qG5bs-L9sJKoT1LC5grGT77sfW0Z8
${BROWSER}    Chrome
${USERNAME}    Admin
${PASSWORD}    admin123
${BROWSER}     Chrome
${Login}      xpath=//button[@type='submit']
${text}      xpath=//input[@name='username']
${passwordText}      xpath=//input[@placeholder='Password']
${firstname}      xpath=(//input[contains(@class,'firstname')])

${lastname}      xpath=(//input[contains(@class,'lastname')])
${Employee ID}      xpath=(//label[text()='Employee Id']/following::input[contains(@class,'oxd-input oxd-input--active')])
${PIM}      xpath=(//span[@class='oxd-text oxd-text--span oxd-main-menu-item--name'][normalize-space()='PIM'])[1]
${Add Employee}      xpath=(//a[normalize-space()='Add Employee'])[1]
${save}      xpath=(//button[normalize-space()='Save'])
${popup}      xpath=(//p[text()='Successfully Saved'])
${popup2}  xpath=//div[contains(@class,'oxd-toast-content')]//p    10s#
${popUpText}  xpath=//div[contains(@class,'oxd-toast-content')]//p
${personalDetails_title}    xpath=//h6[normalize-space()='Personal Details']
${Gender}    xpath=//label[normalize-space()='Gender']
${Female_Radio}    xpath=//label[.='Female']
${Employee_List}    xpath=//li[@class="oxd-topbar-body-nav-tab --visited"]
${var} =    ${EMPTY}
${EXCEL_FILE}     tests/demo.xlsx
${SHEET_NAME}     Sheet1

${Video_Path}    xpath=//*[@id="movie_player"]//div[@class= "ytp-progress-bar"]
${Videotitle}    xpath=//yt-formatted-string[contains(@class,'style-scope ytd-watch-metadata')]

${VIDEO_SLIDER}    xpath=//div[@role='slider']
${PLAY_BUTTON}     xpath=//button[@aria-label='Play']
${VIDEO_TITLE2}     xpath=//h1//yt-formatted-string
