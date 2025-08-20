*** Settings ***
Resource          CommonKeywords.robot

*** Keywords ***

Select Application
    [Arguments]    ${app}
    IF    "${app}"=="ข้อมูลทั่วไป"
        Click    //app-step-form-application-main//div[@id="application.general.display"]//button
    ELSE IF    "${app}"=="ประวัติสุขภาพ"
        Click    //app-step-form-application-main//div[@id="application.medical.display"]//button
    ELSE IF    "${app}"=="ประวัติการทำประกัน"
        Click    //app-step-form-application-main//div[@id="application.otherInsurance.display"]//button
    ELSE IF    "${app}"=="ข้อมูลการติดต่อ"
        Click    //app-step-form-application-main//div[@id="application.address"]//button
    ELSE IF    "${app}"=="ข้อมูลอาชีพ/รายได้"
        Click    //app-step-form-application-main//div[@id="application.occupation"]//button
    ELSE IF    "${app}"=="ข้อมูลผู้รับผลประโยชน์"
        Click    //app-step-form-application-main//div[@id="application.beneficiary"]//button
    ELSE IF    "${app}"=="FATCA"
        Click    //app-step-form-application-main//div[@id="application.fatca"]//button
    ELSE IF    "${app}"=="CRS"
        Click    //app-step-form-application-main//div[@id="application.crs"]//button
    ELSE IF    "${app}"=="TAX"
        Click    //app-step-form-application-main//div[@id="application.tax"]//button
    ELSE IF    "${app}"=="ยืนยันถ้อยแถลง"
        Click    //app-step-form-application-main//div[@id="application.confirmStatement"]//button
    END


# ข้อมูลทั่วไป
Input Height
    [Arguments]    ${height}
    Type Text    //input[@formcontrolname="heigh"]    ${height}
Input Weight
    [Arguments]    ${weight}
    Type Text    //input[@formcontrolname="weigh"]    ${weight}
Select Marital Status
    [Arguments]    ${status}    ${spprename}=${EMPTY}    ${spfirstname}=${EMPTY}    ${splastname}=${EMPTY}
    IF    "${status}"=="โสด"
        Click    //app-general-section-1//ion-checkbox[@formcontrolname="single"]
    ELSE IF    "${status}"=="สมรส"
        Click    //app-general-section-1//ion-checkbox[@formcontrolname="marry"]
        Click    //*[@id="generalSelectPrefixSpouse"]//input
        Type Text    //*[@id="generalSelectPrefixSpouse"]//input    ${spprename}
        Click    //*[@class="ddl-autocomplete"]//label[text()="${spprename}"]
        Type Text    //input[@formcontrolname="spouseName"]    ${spfirstname}
        Type Text    //input[@formcontrolname="spouseLastname"]    ${splastname}
    ELSE IF    "${status}"=="หย่า"
        Click    //app-general-section-1//ion-checkbox[@formcontrolname="divorce"]
    ELSE IF    "${status}"=="หม้าย"
        Click    //app-general-section-1//ion-checkbox[@formcontrolname="widowed"]
    END

Select Name Change
    [Arguments]    ${isChange}    ${oldname}=${EMPTY}    ${oldlastname}=${EMPTY}
    IF    "${isChange}"=="ไม่เคย"
        Click    //app-general-section-1//input[@id="isChangeName"]
    ELSE IF    "${isChange}"=="เคย"
        Click    //app-general-section-1//input[@id="noChangeName"]
        Type Text    //input[@formcontrolname="old_name"]    ${oldname}
        Type Text    //input[@formcontrolname="old_lastname"]    ${oldlastname}
    END

Input Citizen ID
    [Arguments]    ${id}
    Type Text    //input[@formcontrolname="identifyId"]    ${id}

Select Expiry Date
   [Arguments]    ${date}
    IF    "${date}"=="ตลอดชีพ"
       Click    //input[@formcontrolname="identifyNoExpire"]
    ELSE
        Click    //input[@formcontrolname="identifyExpireDate"]
        ${day}    ${month}    ${year}    Convert String To Birthdate    ${date}
        Click Element by javascript    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.calendar-month-year').querySelector('button')
        Select Year Application    ${year}
        Select Month Application    ${month}
        Click Element by javascript    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.datetime-year').querySelector('button')
        Select Day Application    ${day}
        Sleep    1s
        Click    //ion-datetime[@id="datetime2General"]//ion-button[text()="ตกลง"]
    END

Select Year Application
    [Arguments]    ${year}
    FOR    ${index}    IN RANGE    1    86
        ${text}    Evaluate JavaScript    ${None}    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.year-column').querySelector('ion-picker-column-option:nth-child(${index})').innerText
        ${text}    Get Regexp Matches    ${text}    \\d+
        ${text}    Set Variable    ${text[0]}
        IF    ${text}==${year}
            Click Element by javascript    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.year-column').querySelector('ion-picker-column-option:nth-child(${index})').shadowRoot.querySelector('button')
            Exit For Loop
        END
    END

Select Month Application
    [Arguments]    ${month}
    ${month}    Convert To Integer    ${month}
    Click Element by javascript    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.month-column').querySelector('ion-picker-column-option:nth-child(${month})').shadowRoot.querySelector('button')

Select Day Application
    [Arguments]    ${day}
    Sleep    0.5s
    ${day}    Convert To Integer    ${day}
    Click Element by javascript    document.querySelector('ion-datetime#datetime2General').shadowRoot.querySelector('.calendar-month:nth-child(2)').querySelector('[data-day="${day}"]')

Go Next Page Appform
    Click    //ion-fab-button[contains(text(),"ถัดไป")]



# ประวัติสุขภาพ
# Select Health Step One

# Select Health Step Two

# Select Health Step Three
    
   
# ประวัติการทำประกัน
Select Insurance History
    Click    //ion-checkbox[contains(text(),"ไม่มี")] 