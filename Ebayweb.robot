*** Settings ***
Library            SeleniumLibrary
Resource           ${CURDIR}/Ebayvariable.robot
Resource           ${CURDIR}/Ebaykeyword.robot
Suite Setup        Set Selenium Speed    0.5s
Test Setup         Open Ebay Browser
Test Teardown      Close Browser 
Suite Teardown     Close All Browsers
Default Tags       Pass

*** Test Cases ***
Verify Input Text - Key
    [Documentation]    ตรวจสอบการกรอกข้อมูล
    Verify Input Search Data - Press Key

Verify Input Text - btn
    Verify Input Search Data - Click btn

Verify Result Data
    Verify Input Search Data - Press Key
    Wait Until Element Is Visible    ${locator_resultNumber}    30s
    Verify Result Data    ${locator_resultNumber}

Verify Result - Checkbox
    Verify Input Search Data - Click btn
    Wait Until Element Is Visible    ${locator_resultNumber}    30s
    Click Element    ${locator_chkbox_apple}
    Verify Result Data    ${locator_resultNumber}

Verify Result - Checkbox Condition
    Verify Input Search Data - Press Key
    Wait Until Element Is Visible    ${locator_resultNumber}    30s
    select checkbox    ${locator_chkbox_conditon}
    Verify Result Data    ${locator_resultNumber}

Verify Result - Checkbox Price
    Verify Input Search Data - Press Key
    Wait Until Element Is Visible    ${locator_resultNumber}    30s
    Set Focus To Element    ${locator_chkbox_price}
    select checkbox    ${locator_chkbox_price}
    Verify Result Data    ${locator_resultNumber}

Verify Result Data to Keyword
    [Documentation]    ตรวจสอบการกรอกหลายข้อมูล
    [Tags]    brands
    [Setup]
    [Template]    Verify Input Search Data - Press Key Template
    iphone
    huawei
    samsung
    oppo
    [Teardown]