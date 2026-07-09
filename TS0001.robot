*** Settings ***
Documentation     TS0001 Automated Test Suite
Library           SeleniumLibrary
Library           BuiltIn

Suite Setup       Suite Setup Keywords
Test Setup        Method Setup
Test Teardown     Method Teardown
Suite Teardown    Suite Teardown Keywords


*** Variables ***
${BASE_URL}           https://opensource-demo.orangehrmlive.com
${TIMEOUT}            15s
${DELAY}              0.5s
${LOGIN_URL}           https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${USERNAME}           Admin
${PASSWORD}           admin123
${DASHBOARD_URL}           https://opensource-demo.orangehrmlive.com/web/index.php/dashboard/index
${ELEMENT_1}           name=username
${ELEMENT_2}           name=password
${ELEMENT_3}           xpath=//button[normalize-space()='Login']


*** Keywords ***
Suite Setup Keywords
    Log    Suite setup started
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
        Call Method    ${options}    add_argument    --headless
        Call Method    ${options}    add_argument    --no-sandbox
        Call Method    ${options}    add_argument    --disable-dev-shm-usage
        Call Method    ${options}    add_argument    --disable-gpu
        Call Method    ${options}    add_argument    --disable-software-rasterizer
        Call Method    ${options}    add_argument    --no-first-run
        Call Method    ${options}    add_argument    --disable-extensions
        Call Method    ${options}    add_argument    --disable-web-security
        Call Method    ${options}    add_argument    --allow-running-insecure-content
        Call Method    ${options}    add_argument    --user-data-dir\=/tmp/chrome_4d8098a6c6f74764b25ec590a3b853e2
        Call Method    ${options}    add_argument    --remote-debugging-port\=0
        Call Method    ${options}    add_argument    --user-agent\=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/118.0.0.0 Safari/537.36
        Log To Console    ${options.arguments}
        Create Webdriver    Chrome    options=${options}

Suite Teardown Keywords
    Log    Suite teardown started
        Run Keywords    Capture Page Screenshot    AND    Close Browser
    Log    Browser closed successfully

Method Setup
    Log    Test setup started
    Log    Test setup completed

Method Teardown
    Log    Test teardown started
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=1]
    Go To    ${LOGIN_URL}
    Sleep    2000ms
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=1]
    Log    Test teardown completed

Capture Screenshot On Failure
    Run Keyword If Test Failed    Capture Page Screenshot


*** Test Cases ***

TS0001
    [Documentation]    TS0001
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=1]
    Maximize Browser Window
    Set Window Size    1920    1080
    Sleep    ${DELAY}
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=1]
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=2]
    Go To    ${LOGIN_URL} 
    Wait Until Location Contains    /web/index.php/auth/login    ${TIMEOUT}
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=2]
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=3]
    Wait Until Element Is Visible    ${ELEMENT_1}     ${TIMEOUT}
    Wait Until Element Is Enabled    ${ELEMENT_1}     ${TIMEOUT}
    Input Text    ${ELEMENT_1}     ${USERNAME} 
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=3]
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=4]
    Wait Until Element Is Visible    ${ELEMENT_2}     ${TIMEOUT}
    Wait Until Element Is Enabled    ${ELEMENT_2}     ${TIMEOUT}
    Input Text    ${ELEMENT_2}     ${PASSWORD} 
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=4]
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=5]
    Wait Until Element Is Visible    ${ELEMENT_3}     ${TIMEOUT}
    Wait Until Element Is Enabled    ${ELEMENT_3}     ${TIMEOUT}
    Click Element    ${ELEMENT_3} 
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=5]
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_START order=6]
    Go To    ${DASHBOARD_URL} 
    Wait Until Location Contains    /web/index.php/dashboard/index    ${TIMEOUT}
    Log To Console    [QA_TOUCH_AUTOMATE_STEP_END order=6]
