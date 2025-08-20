*** Settings ***
Library           OperatingSystem
Library           DateTime
Library           String
# Library           DatabaseLibrary
# Library           RequestsLibrary
Library           Browser
Library    Collections
#Resource          ../../../../../../Config/LocalConfig.txt
# Resource          ../Repository/CommonRepository.txt
# Resource          ../Repository/AppFormRepository.txt
# Resource          ../Repository/LoginRepository.txt
# Resource          ../Repository/ProspectRepository.txt
# Resource          ../Repository/QuotationRepository.txt
# Resource          ../Variables/CommonVariable.txt
# Resource          ../Variables/APIVariable.txt
Resource          Login.robot
Resource          Quotation.robot
Resource          Appform.robot
# Resource          Database.robot
# Resource          API.robot
# Resource          BenefitExample.robot
#Resource          ../../../../AtlasArcadia/Common/ParallelLocalConfigKeyWord.txt
# Library          ../../../../AtlasArcadia/Library/Common/TestcaseParallelExecutor.py

*** Variables ***
${window_fullscreen_size}       {'width': 1900, 'height': 1000}

*** Keywords ***
Open E-Selling Website
    Set Up Browser Fullscreen
    # IF    ${isCIMB}
    #     New Page    ${lo_TLPromptURL_cimb_${ar_environment}}
    # ELSE
    #     New Page    ${lo_TLPromptURL_${ar_environment}}
    # END
    # Open Browser    ${lo_TLPromptURL_${ar_environment}}    pause_on_failure=${True}
    # New Page    https://sit-partners-salestools.thailife.com/partnership-sales-tools-web/#/login
    New Page    https://uat-partners-salestools.thailife.com/partnership-sales-tools-web/#/login
    # New Page    https://pre-partners-salestools.thailife.com/partnership-sales-tools-web/#/login
    # New Page    https://partners-salestools.thailife.com/partnership-sales-tools-web/#/login

Set Up Browser Fullscreen
    [Documentation]
    ...    browser=chromium (Google Chrome, Microsoft Edge (since 2020), Opera)
    ...    browser=firefox (Mozilla Firefox)
    ...    browser=webkit (Apple Safari, Mail, AppStore on MacOS and iOS)
    [Tags]    keyword_action
    [Arguments]    ${browser}=chromium    ${headless}=${False}    ${ignore_ssl_certificate}=${False}    ${downloads_path}=${None}    ${browser_timeout_new_context}=90s
    Set Browser Timeout    ${browser_timeout_new_context}
    ${active_context}           Create List
    ${active_context_list}      Get Variable Value    $CONTEXT_LIST    ${active_context}
    ${active_context_length}    Get Length            ${active_context_list}
    IF    ${active_context_length} == 0
        New Browser    browser=${browser}    headless=${headless}    downloadsPath=${downloads_path}
        ${id_context}    New Context    acceptDownloads=${True}    ignoreHTTPSErrors=${ignore_ssl_certificate}    viewport=${window_fullscreen_size}
    ELSE
        ${id_context}    New Context    acceptDownloads=${True}    ignoreHTTPSErrors=${ignore_ssl_certificate}    viewport=${window_fullscreen_size}
    END
    Append To List    ${active_context_list}    ${id_context}
    Set Suite Variable    \${CONTEXT_LIST}    ${active_context_list}
    RETURN    ${id_context}

input amount with numpad
    [Arguments]    ${amount}
    ${amount}    Convert To String    ${amount}
    ${length}    Get Length    ${amount}
    @{num}    Split String To Characters    ${amount}
    FOR    ${index}    IN RANGE    0    ${length}
        ${matches}=    Get Regexp Matches    ${num[${index}]}    ^\\d$
        Log    ${matches}
        IF    ${matches}!=[]
            IF    '${ar_environment}'=='poi'
                Click Element by javascript    document.querySelector('Calculator').querySelector('button#cal-num-${matches[0]}')
            ELSE
                Click    xpath=//ion-row[contains(@class,"portrait")]//button//span[text()="${matches[0]}"]
            END
        ELSE
            Continue For Loop
        END
    END

Generate Citizen Id
    @{each_number}    Set Variable    0    1    2    3    4
    ...    5    6    7    8    9
    @{temp_CitizenID}    Create List
    FOR    ${index_number}    IN RANGE    12
        Log    ${index_number}
        ${number}=    Evaluate    random.choice(@{each_number})    random
        ${number}=    Convert To Integer    ${number}
        ${number}=    Run Keyword If    ${index_number} == 0    Set Variable    1    ELSE    Set Variable    ${number}
        Append To List    ${temp_CitizenID}    ${number}
    END
    Log list    ${temp_CitizenID}
    ${temp_number}=    Evaluate    (${temp_CitizenID[0]}*13)+(${temp_CitizenID[1]}*12)+(${temp_CitizenID[2]}*11)+(${temp_CitizenID[3]}*10)+(${temp_CitizenID[4]}*9)+(${temp_CitizenID[5]}*8)+(${temp_CitizenID[6]}*7)+(${temp_CitizenID[7]}*6)+(${temp_CitizenID[8]}*5)+(${temp_CitizenID[9]}*4)+(${temp_CitizenID[10]}*3)+(${temp_CitizenID[11]}*2)
    Log    ${temp_number}
    ${temp_number_mod}=    Evaluate    abs(${temp_number}%11)
    ${last_number}=    Evaluate    abs((11-${temp_number_mod})%10)
    Append To List    ${temp_CitizenID}    ${last_number}
    Log list    ${temp_CitizenID}
    ${len_CitizenID}=    Get Length    ${temp_CitizenID}
    ${indexCitizenID}=    Set Variable    0
    FOR    ${each_CitizenID}    IN    @{temp_CitizenID}
        Log    ${each_CitizenID}
        ${to_string}=    Run Keyword If    "${indexCitizenID}" == "0"    Catenate    ${each_CitizenID}    ELSE    Catenate    ${to_string}
        ${to_string}=    Run Keyword If    "${indexCitizenID}" > "0"    Catenate    SEPARATOR=    ${to_string}    ${each_CitizenID}    ELSE    Catenate    ${to_string}
        Log    ${to_string}
        ${indexCitizenID}=    Evaluate    ${indexCitizenID}+1
    END
    Log    ${to_string}
    RETURN    ${to_string}

Generate TelNo
    @{each_number}    Set Variable    0    1    2    3    4
    ...    5    6    7    8    9
    @{temp_Telno}    Create List
    FOR    ${index_number}    IN RANGE    10
        Log    ${index_number}
        ${number}=    Evaluate    random.choice(@{each_number})    random
        ${number}=    Convert To Integer    ${number}
        IF    ${index_number} == 0
            ${number}    Set Variable    0
        ELSE IF    ${index_number} == 1
            ${number}    Set Variable    8
        ELSE
            ${number}    Set Variable    ${number}
        END
        Append To List    ${temp_Telno}    ${number}
    END
    Log list    ${temp_Telno}
    ${len_Telno}=    Get Length    ${temp_Telno}
    ${indexTelno}=    Set Variable    0
    FOR    ${each_Telno}    IN    @{temp_Telno}
        Log    ${each_Telno}
        ${to_string}=    Run Keyword If    "${indexTelno}" == "0"    Catenate    ${each_Telno}    ELSE    Catenate    ${to_string}
        ${to_string}=    Run Keyword If    "${indexTelno}" > "0"    Catenate    SEPARATOR=    ${to_string}    ${each_Telno}    ELSE    Catenate    ${to_string}
        Log    ${to_string}
        ${indexTelno}=    Evaluate    ${indexTelno}+1
    END
    Log    ${to_string}
    RETURN    ${to_string}

Verify Text Exist On Selector
    [Documentation]    check only text exist in selector
    [Arguments]    ${selector}
    ${actual_text}    Get Text    ${selector}    matches    .+
    ...    message=Validate assertion: Text in selector "${selector}" is not exist.

Click Element by javascript
    [Arguments]    ${locator}
    Sleep    1s
    @{locator1}    Split String    ${locator}    |
    ${count}    Get Length    ${locator1}
    IF    ${count}>1
        FOR    ${index}    IN RANGE    0    ${count}
            Log    ${locator1}[${index}]
            ${path}    Remove String    ${locator1}[${index}]    ${SPACE}
            ${rtn}    Run Keyword and Return Status    Evaluate JavaScript    ${None}    ${path}.checkVisibility();
            IF    ${rtn}==${True}
                Exit For Loop
            END
        END
    ELSE
        ${path}    Set Variable    ${locator}
    END
    # ${locator}=    Replace String    ${locator}    \"    \\\"
    # ${locator}=    Remove String    ${locator}    xpath=
    Evaluate JavaScript    ${None}    ${path}.click();

Add comma to number
    [Arguments]    ${intMoney}
    log    ${intMoney}
    ${status}    Run Keyword And Return Status    Convert To Integer    ${intMoney}
    Return From Keyword If    "${status}" == "${False}"    ${intMoney}
    ${rawMoney}=    Convert To String    ${intMoney}
    ${totalNumber}=    Convert To List    ${rawMoney}
    ${total}=    Evaluate    len(${totalNumber})
    ${resultText}=    Set Variable    ${EMPTY}
    FOR    ${NUMBER}    IN RANGE    0    ${total}
        log    ${NUMBER}
        ${INDEX}    Evaluate    (${total}-(${NUMBER}+1))
        log    ${totalNumber[${INDEX}]}
        ${CommaIndex}=    Evaluate    (${NUMBER}+1)%3
        ${currentIndex}    Evaluate    ${NUMBER}+1
        log    ${CommaIndex}
        log    ${total}
        log    ${currentIndex}
        ${resultText}=    Run Keyword If    ${CommaIndex}>0    Evaluate    "${totalNumber[${INDEX}]}"+"${resultText}"
        ...    ELSE IF    ${CommaIndex}==0 and ${total}> ${currentIndex}    Evaluate    ","+"${totalNumber[${INDEX}]}"+"${resultText}"
        ...    ELSE IF    ${CommaIndex}==0 and ${total}== ${currentIndex}    Evaluate    "${totalNumber[${INDEX}]}"+"${resultText}"
        log    ${resultText}
    END
    log    ${resultText}
    RETURN    ${resultText}

Keywords For Teardown
    Run Keyword If Test Failed    Take Screenshot
    ${pgs}    Run Keyword If Test Failed    Get Page Source
    Run Keyword If Test Failed    Log    ${pgs}
    Close Browser

Convert Number To Thai
    [Arguments]    ${num}
    ${num}    Replace String    ${num}    1    หนึ่ง
    ${num}    Replace String    ${num}    2    สอง
    ${num}    Replace String    ${num}    3    สาม
    ${num}    Replace String    ${num}    4    สี่
    ${num}    Replace String    ${num}    5    ห้า
    ${num}    Replace String    ${num}    6    หก
    ${num}    Replace String    ${num}    7    เจ็ด
    ${num}    Replace String    ${num}    8    แปด
    ${num}    Replace String    ${num}    9    เก้า
    ${num}    Replace String    ${num}    0    ศูนย์
    RETURN    ${num}

Random Weight
    # ${weight}    Generate Random String    2    [NUMBERS]
    ${weight}    Evaluate    random.sample(range(50, 60),1)
    RETURN    ${weight}

Random Height
    # ${height}    Generate Random String    3    [NUMBERS]
    ${height}    Evaluate    random.sample(range(140, 170),1)
    RETURN    ${height}

Random Name
    ${n}    Create List    ทดสอบ    ทดลอง    ทดเลข    ทดน้ำ    ทดไฟ    โหลด    โหลดพรี    โหลดเทส    โหลดแบ็ค
    ${chars}    Evaluate    random.sample(${n},1)
    ${num}    Evaluate    random.sample(range(11, 999),1)
    ${num}    Convert To String    ${num}[0]
    ${num}    Convert Number To Thai    ${num}
    ${name}    Set Variable    ${chars}${num}
    RETURN    ${name}

Random Last Name
    ${n}    Create List    เคส    ลาส    เอส    มาส    เทส    พรี    นาวี    เฟซ    จี    ลิควิด   ทาลอน    เปเปอร์
    ${chars}    Evaluate    random.sample(${n},1)
    ${num}    Evaluate    random.sample(range(11, 999),1)
    ${num}    Convert To String    ${num}[0]
    ${num}    Convert Number To Thai    ${num}
    ${name}    Set Variable    ${chars}${num}
    RETURN    ${name}

Set First Name
    [Arguments]    ${name1}
    IF    "${name1}"=="None"
        ${Rname}    Random Name
        ${name}    Set Variable    ${Rname}
    ELSE
        ${name}    Set Variable    ${name1}
    END
    RETURN    ${name}

Set Last Name
    [Arguments]    ${name1}
    IF    "${name1}"=="None"
        ${Rname}    Random Last Name
        ${name}    Set Variable    ${Rname}
    ELSE
        ${name}    Set Variable    ${name1}
    END
    RETURN    ${name}

Convert String To Birthdate
    [Arguments]    ${str}
    ${str}    Convert To String    ${str}
    ${p1}    Get Regexp Matches    ${str}    \\d{2}
    ${p2}    Get Regexp Matches    ${str}    \\d{4}
    Log    ${p1}
    Log    ${p2}
    ${day}    Set Variable    ${p1}[0]
    ${day}    Convert To Integer    ${day}
    ${day}    Convert To String    ${day}
    ${month}    Set Variable    ${p1}[1]
    ${month}    Convert To Integer    ${month}
    ${month}    Convert To String    ${month}
    ${year}    Set Variable    ${p2}[0]
    RETURN    ${day}    ${month}    ${year}