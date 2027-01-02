/**
 * This class is an invocable Apex class that allows the creation of lead records in Salesforce.
 * It provides an invocable method that can be called from Flow or Process Builder to create a lead record based on the input parameters provided.
 * The class also includes inner classes for defining the input parameters and output structure for the lead creation process.
 */
public with sharing class CreateLead_Invocable {
    /**
     * Creates a new lead record from the supplied invocable input.
     *
     * @param inputs The lead creation inputs supplied by Flow (Apply For Loan Lead Form).
     * @return The lead creation output records.
     */
    @InvocableMethod(label='Create Lead' description='Creates a new lead record based on the input parameters.')
    public static List<LeadOutput> createLead(List<LeadInput> inputs) {
        // Create instance for output
        List<LeadOutput> outputInstance = new List<LeadOutput>();
        List<Lead> leadList = new List<Lead>();

        if(inputs.size() > 1) {
            LeadOutput output = new LeadOutput();
            output.status = 'Failed';
            output.errorMessage = Constant.MULTIPLE_RECORDS_NOT_ALLOWED;
            
            outputInstance.add(output);
            return outputInstance;
        }

        // Validate input parameters
        for(LeadInput input : inputs)  {
            LeadOutput output = new LeadOutput();
            String message = '';

            // // Validate input parameters using LoanApplicationValidator class
            message += LoanApplicationValidator.checkDuplicateLead(input);
            message += LoanApplicationValidator.validateEmail(input.email);
            message += LoanApplicationValidator.validateMobilePhone(input.phone);
            message += LoanApplicationValidator.validateLoanAmount(input.loanAmount);

            if(!String.isBlank(message)) {
                output.status = 'Failed';
                output.errorMessage = message;

                outputInstance.add(output);
                return outputInstance;
            }

            if(String.isBlank(message)) {
                // Create new Lead Record
                Lead lead = new Lead();

                lead.FirstName = input.firstName;
                lead.LastName = input.lastName;
                lead.Email = input.email;
                lead.MobilePhone = input.phone;
                lead.Title = input.title;
                lead.Company = input.company;
                lead.Desired_Loan_Amount__c = input.loanAmount;
                lead.Loan_Type__c = input.loanType;

                leadList.add(lead);

                // Request to create lead record
                LeadOutput output = LeadService.createLeadRecord(leadList);
                outputInstance.add(output);
            }
        }
        return outputInstance;
    }

    /**
     * Input parameters for creating a lead through the invocable method.
     */
    public class LeadInput {
        // Input parameters for personal information
        @InvocableVariable(label='First Name' description='The first name of the lead.')
        public String firstName;

        @InvocableVariable(label='Last Name' description='The last name of the lead.')
        public String lastName;

        @InvocableVariable(label='Email' description='The email address of the lead.')
        public String email;

        @InvocableVariable(label='Phone' description='The phone number of the lead.')
        public String phone;

        @InvocableVariable(label='Title' description='The title of the lead.')
        public String title;

        @InvocableVariable(label='Company' description='The company of the lead.')
        public String company;

        // Input parameters for loan information
        @InvocableVariable(label='Desired Loan Amount' description='The loan amount requested by the lead.')
        public Decimal loanAmount;

        @InvocableVariable(label='Loan Type' description='The type of loan requested by the lead.')
        public String loanType;
    }

    /**
     * Output structure for the lead creation process.
     */
    public class LeadOutput {
        @InvocableVariable(label='Lead ID' description='The ID of the created lead record.')
        public String leadId;

        @InvocableVariable(label='Status' description='The status of the lead creation process.')
        public String status;

        @InvocableVariable(label='Error Message' description='Any error message encountered during lead creation.')
        public String errorMessage;
    }
}