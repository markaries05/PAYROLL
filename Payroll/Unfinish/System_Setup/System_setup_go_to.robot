*** Settings ***
Library    SeleniumLibrary
Variables    ../../Elements/Home_elements.yml
Variables    ../../Elements/System_Setup_elemets.yml
Resource     ../../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***
Go to Payroll_benefits
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Benefits}
    Sleep    3S
Go to Payroll Deductions
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Deduction}
    Sleep    3S
Go to Project Title
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Project_Title}
    Sleep    3S
Go to Fund Cluster Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Fund_Cluster_Reference}
    Sleep    3S
Go to Additional/Adjustments
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Additional_Adjustments}
    Sleep    3S
Go to Hazard Pay Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Hazard_Pay_Reference}
    Sleep    3S
Go to Laundry Allowance Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Laundry_Allowance_Reference}
    Sleep    3S
Go to RATA Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_RATA_Reference}
    Sleep    3S
Go to Leave Monetization
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Leave Monetization}
    Sleep    3S
Go to SRI Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_SRI_Reference}
    Sleep    3S
Go to Subsistence Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Subsistence_Reference}
    Sleep    3S
Go to Honoraria Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Honoraria_Reference}
    Sleep    3S
Go to BAC Honoraria Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_BAC_Honoraria_Reference}
    Sleep    3S
Go to Overtime Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Overtime_Reference}
    Sleep    3S
Go to Tax Type Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Tax_Type_Reference}
    Sleep    3S
Go to SSS-Amount of Contribution
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_SSS-Amount_of_Contribution}
    Sleep    3S
    