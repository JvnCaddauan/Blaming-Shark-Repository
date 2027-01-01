/**
 * Defines shared constant values used by the application.
 */
public without sharing class Constant {
    // Define constant variables for object API names
    public static final String LEAD_OBJECT_API_NAME = Schema.Lead.getSObjectType().getDescribe().getName();

    // Define constant variables for permission types
    public static final String CREATE_PERMISSION = 'create';
    public static final String READ_PERMISSION = 'read';
    public static final String EDIT_PERMISSION = 'edit';
    public static final String DELETE_PERMISSION = 'delete';

    // Define constant variables via Custom Labels for error messages
    public static final String INVALID_LOAN_AMOUNT = System.label.Invalid_Loan_Amount;
    public static final String INVALID_PHONE_FORMAT = System.label.Invalid_Phone_Format;
    public static final String BLANK_PHONE_NUMBER = System.label.Blank_Phone_Number;
    public static final String INVALID_EMAIL_FORMAT = System.label.Invalid_Email_Format;
    public static final String BLANK_EMAIL_ADDRESS = System.label.Blank_Email_Address;
    public static final String MULTIPLE_RECORDS_NOT_ALLOWED = System.label.Multiple_Records_Not_Allowed;

    // Define constant variables for regex patterns
    public static final String EMAIL_REGEX = '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$';
    public static final String PHONE_REGEX = '^(09\\d{9}|\\+639\\d{9})$';
}