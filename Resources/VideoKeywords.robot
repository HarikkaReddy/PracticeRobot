*** Settings ***

Library    SeleniumLibrary
Resource     ../Resources/Variables.robot

*** Keywords ***
Open the Browser with URL
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${Video_Path}    15s
    
 
Verify element Text before drag
    Wait Until Element Contains    ${Videotitle}    Playwright Beginner Tutorial 1 | What is Playwright    5s    #Before Drag and Drop
    ${text}=    Get Element Attribute    ${Video_Path}    title
    Log To Console    Text before drag: ${text}
Drag the element and drop by offset
    Drag And Drop By Offset    ${Video_Path}    -200    0
    sleep    2s
    Capture Page Screenshot    ${OUTPUT_DIR}${/}Video_-200.png
    Log To Console    OutputDirectory: ${OUTPUT_DIR}${/}
    Drag And Drop By Offset    ${Video_Path}    -100    0
    sleep    2s
    Capture Page Screenshot    ${OUTPUT_DIR}${/}Video_-100.png
    
    Drag And Drop By Offset    ${Video_Path}    50    0
    sleep    2s
    Capture Page Screenshot    ${OUTPUT_DIR}${/}Video_-50.png
    
    Drag And Drop By Offset    ${Video_Path}    100    0
    Capture Page Screenshot    ${OUTPUT_DIR}${/}Video_100.png
    

Verify change in Text
    Element Text Should Be    ${Video_Path}    Introduction 0 Minutes 2 Seconds of 13 Minutes 4 Seconds    #After Drag and Drop

Fast Forward Video
    Press Keys    ${Video_Path}    Right Right Right

Drag Slider To Minutes

    [Arguments]    ${target_minutes}    ${total_minutes}

    ${size}=    Get Element Size    ${VIDEO_SLIDER}

    ${width}=    Set Variable    ${size}[0]

    Log To Console    Width: ${width}

    ${offset}=    Evaluate
    ...    (${target_minutes} / ${total_minutes}) * ${width}

    Log To Console    Float Offset: ${offset}

    # Convert float to integer
    ${offset}=    Convert To Integer    ${offset}

    Log To Console    Integer Offset: ${offset}

    Drag And Drop By Offset
    ...    ${VIDEO_SLIDER}
    ...    ${offset}
    ...    0
    Capture Page Screenshot    ${OUTPUT_DIR}${/}Dragger_Slider.png

Load And Play Youtube Video

    Wait Until Element Is Visible
    ...    ${VIDEO_TITLE2}
    ...    20s

    Wait Until Element Is Visible
    ...    ${VIDEO_SLIDER}
    ...    20s

    # Click play if paused
    Click Element    ${PLAY_BUTTON}

    Sleep    3s

    