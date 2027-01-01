/**
 * Provides validation helpers for loan applications and lead duplicate checks.
 */
public inherited sharing class LoanApplicationValidator {
    /**
     * Checks whether a lead already exists with the supplied lead details.
     * @param input Lead details to use for the duplicate check.
     * @return A duplicate lead message when found; otherwise an empty string.
     */
    public static String checkDuplicateLead(CreateLead_Invocable.LeadInput input) {
        // Query to check for existing lead with the same details 
        List<Lead> existingLead = [
            SELECT Id, Name
            FROM Lead 
            WHERE Email = :input.email 
            AND FirstName = :input.firstName
            AND LastName = :input.LastName 
            AND MobilePhone = :input.phone
            WITH USER_MODE
            LIMIT 1
        ];

        // If no lead is found, return an empty string; otherwise return a duplicate lead message Name and Id
        if(!existingLead.isEmpty()) {
            return 'Duplicate lead found: '+existingLead[0].Id+ ' Name: '+existingLead[0].Name;
        }
        return '';
    }

    /**
     * Checks an object's user-mode permission for the requested operation.
     * @param sObjectName API name of the object to inspect.
     * @param permissionType Permission operation: read, create, update, or delete.
     * @return True when the current user has the requested permission.
     */
    public static Boolean checkUserPermission(String sObjectName, String permissionType) {
        // Check if param is empty
        if(String.isBlank(sObjectName) || String.isBlank(permissionType)) {
            return false;
        }

        // get object type from sObjectName
        Schema.SObjectType objType = Schema.getGlobalDescribe().get(sObjectName);
        if(objType == null) {
            return false;
        }

        Schema.DescribeSObjectResult objDescribe = objType.getDescribe();

        switch on permissionType.toLowerCase() {
            when 'read' {
                return objDescribe.isAccessible();
            }
            when 'create' {
                return objDescribe.isCreateable();
            }
            when 'update' {
                return objDescribe.isUpdateable();
            }
            when 'delete' {
                return objDescribe.isDeletable();
            }
            when else {
                return false;
            }
        }
    }

    /**
     * Validates that a loan amount is positive and within the supported maximum.
     * @param loanAmount Loan amount to validate.
     * @return An invalid-loan-amount message when invalid; otherwise an empty string.
     */
    public static String validateLoanAmount(Decimal loanAmount) {
        if(loanAmount == null || loanAmount <= 0 || loanAmount > 1000000) {
            return Constant.INVALID_LOAN_AMOUNT;
        }

        return '';
    }

    /**
     * Validates a mobile phone number against the configured phone format.
     * @param phone Mobile phone number to validate.
     * @return A phone validation message when invalid; otherwise an empty string.
     */
    public static String validateMobilePhone(String phone) {
        if(String.isBlank(phone)) {
            return Constant.BLANK_PHONE_NUMBER;
        }else {
            String phonePattern = Constant.PHONE_REGEX;
            Pattern pattern = Pattern.compile(phonePattern);
            if(!pattern.matcher(phone).matches()) {
                return Constant.INVALID_PHONE_FORMAT;
            }
        }

        return '';
    }

    /**
     * Validates an email address against the configured email format.
     * @param email Email address to validate.
     * @return An email validation message when invalid; otherwise an empty string.
     */
    public static String validateEmail(String email) {
        if(String.isBlank(email)) {
            return Constant.INVALID_EMAIL_FORMAT;
        }else if(!isValidEmail(email)) {
            return Constant.BLANK_EMAIL_ADDRESS;
        }

        return '';
    }

    private static Boolean isValidEmail(String email) {
        // email validation using regex pattern
        String emailPattern = Constant.EMAIL_REGEX;
        Pattern pattern = Pattern.compile(emailPattern);
        return email != null && pattern.matcher(email).matches();
    }
}