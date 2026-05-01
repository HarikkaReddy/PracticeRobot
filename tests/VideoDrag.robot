*** Settings ***
Library           SeleniumLibrary
Resource          ../Resources/Variables.robot
Resource          ../Resources/Login.robot
Resource          ../Resources/VideoKeywords.robot
Suite Setup       Open the Browser with URL
Suite Teardown    Close Browser
*** Variables ***
${URL}            https://www.youtube.com/watch?v=4_m3HsaNwOE&list=PLhW3qG5bs-L9sJKoT1LC5grGT77sfW0Z8
${BROWSER}        chrome


    
*** Test Cases ***
 
Verify that the user can drag and drop element by offset
    [Tags]    smoke    youtube
    [documentation]  This test case verifies that a user can drag and drop an element by offset
    Verify element Text before drag
    
    Drag the element and drop by offset   # static
    Sleep    2s
    Drag Slider To Minutes    2   13      #dynamic
    Sleep    2s
    Drag Slider To Minutes    3    13
    Sleep    2s
     

    Load And Play Youtube Video
 
 
