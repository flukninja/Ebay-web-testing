*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/Ebayvariable.robot

*** Keywords ***
Open Ebay Browser
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Wait Until Element Is Visible    ${locator_search}

Verify Input Search Data - Press Key
    Wait Until Element Is Visible    ${locator_search}
    Input Text    ${locator_search}    iphone
    Select Cat
    Press Keys    ${locator_search}    ENTER

Verify Input Search Data - Click btn
    Wait Until Element Is Visible    ${locator_search}
    Input Text    ${locator_search}    iphone
    Select Cat
    Click Element    ${locator_btn_search}

Select Cat
    Wait Until Element Is Visible    ${locator_cat_search}
    Click Element    ${locator_cat_search}
    Select From List By Value    ${locator_cat_search}    58058

Select Product
    Wait Until Element Is Visible    ${locator_nameProduct}
    Click Element    ${locator_nameProduct}
    Wait Until Element Is Visible    ${locator_resultProductName}
    # Sleep    3s
    Close Browser

Verify Result Data
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator_resultNumber}    30s
    ${num}=    Get Text    ${locator}
    IF    ${num} > 0
        Log To Console    ${num} 'pass'
    END

Verify Input Search Data - Press Key Template
    [Arguments]    ${txt}
    Open Ebay Browser
    Wait Until Element Is Visible    ${locator_search}
    Input Text    ${locator_search}    ${txt}
    Select Cat
    Press Keys    ${locator_search}    ENTER
    Close Browser
