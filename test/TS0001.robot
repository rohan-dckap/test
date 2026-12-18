*** Settings ***
Documentation     TS0001 Automated Test Suite
Library           SeleniumLibrary
Library           BuiltIn

Suite Setup       Suite Setup Keywords
Test Setup        Method Setup
Test Teardown     Method Teardown
Suite Teardown    Suite Teardown Keywords


*** Variables ***
${BASE_URL}           ENVIRONMENT_BASE_URL
${CHROME_USER_DATA_DIR}    ${EMPTY}
${TIMEOUT}            15s
${DELAY}              0.5s
${LOGIN_URL}           ENVIRONMENT_BASE_URL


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
        ${unique_profile}=    Evaluate    '/tmp/chrome_' + __import__('uuid').uuid4().hex
        Evaluate    __import__('os').makedirs(r'''${unique_profile}''', exist_ok=True)    modules=os
        Evaluate    __import__('os').chmod(r'''${unique_profile}''', 0o700)    modules=os
        Set Suite Variable    ${CHROME_USER_DATA_DIR}    ${unique_profile}
        Evaluate    $options.add_argument('--user-data-dir=' + $unique_profile)
        Call Method    ${options}    add_argument    --remote-debugging-port\=0
        Call Method    ${options}    add_argument    --user-agent\=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/118.0.0.0 Safari/537.36
        Log To Console    ${options.arguments}
        Create Webdriver    Chrome    options=${options}

Suite Teardown Keywords
    Log    Suite teardown started
        Run Keywords    Capture Page Screenshot    AND    Close Browser
        Run Keyword If    '${CHROME_USER_DATA_DIR}' != '${EMPTY}'    Evaluate    __import__('shutil').rmtree(r'''${CHROME_USER_DATA_DIR}''', ignore_errors=True)    modules=shutil
    Log    Browser closed successfully

Method Setup
    Log    Test setup started
    Log    Test setup completed

Method Teardown
    Log    Test teardown started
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
