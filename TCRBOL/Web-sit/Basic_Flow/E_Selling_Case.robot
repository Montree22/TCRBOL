*** Settings ***
Resource          ../Resource/Keywords/CommonKeywords.robot
Resource    ../Resource/Keywords/Login.robot
Resource    ../Resource/Keywords/Appform.robot

*** Test Cases ***
TestCase
    [Tags]
    Open E-Selling Website
    Login E-Selling    806BN00001    P@ssw0rd 

    # Create Prospect
    # Select Prospect Prename    นาย
    # Input First Name    ทดสอบ
    # Input Last Name    ระบบ
    # Select Birthdate    07    03    2538
    # Input Telno    0999999999
    # Input Referral Code    ไม่มี
    # Go Next Page
    # Select Occupation    กรรมกร / ก่อสร้างทั่วไป
    # Select Plan    GA22
    # Go Next Page
    # Input Sum Insured    300000.00
    # Go Next Page
    # Go Next Page
    # Verify Quotation
    # Go Next Appform
      
    Sleep    5s
    Select Application    ข้อมูลทั่วไป
    Input Height    175
    Input Weight    80
    Select Marital Status    โสด
    Select Name Change    ไม่เคย
    Input Citizen ID    1103701653345
    Select Expiry Date    07/03/2570
    Go Next Page Appform
    Sleep    5s
    Go Next Page Appform

    Select Application    ประวัติสุขภาพ
    Select Health Step One    ไม่มี
    Select Health Step Two
    Select Health Step Three
    Go Next Page Appform
    Sleep    5s


    Select Application    ประวัติการทำประกัน
    Select Insurance History
    



    [Teardown]    Keywords For Teardown