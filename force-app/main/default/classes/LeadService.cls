/**
 * @description Provides lead record operations.
 * This class is an service Apex class that holds the business logic of the business for lead object.
 */
public inherited sharing class LeadService {
    /**
     * @description Creates lead records when the running user has create permission.
     * @param leadList The lead records to create.
     */
    public static void createLeadRecord(List<Lead> leadList) {
        List<Lead> strippedLeadList = new List<Lead>();
        // Check if running user has permissions to create lead records
        Boolean hasPermission = LoanApplicationValidator.checkUserPermission(Constant.LEAD_OBJECT_API_NAME, Constant.CREATE_PERMISSION);

        if(hasPermission && !leadList.isEmpty()) {
            // Strip all inaccessible fields
            for(Lead lead : leadList) {
                SObjectAccessDecision decision = Security.stripInaccessible(AccessType.CREATABLE, new List<Lead> { lead });
                strippedLeadList = (List<Lead>) decision.getRecords();
            }

            // Bulk insert lead after filtering
            Database.saveResult[] result = Database.insert(strippedLeadList, false);
        }
    }
}