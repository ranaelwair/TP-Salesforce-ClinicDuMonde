public with sharing class ClinicControleur {

    // Liste de toutes les cliniques (master)
    @AuraEnabled
    public static List<Clinic__c> findAll() {
        return [SELECT Id, Name, Clinic_Name__c, Other_Clinic_Details__c, Total_Pharmaceutical_Items__c
                FROM Clinic__c ORDER BY Clinic_Name__c LIMIT 50];
    }

    // Recherche de cliniques par nom ou identifiant
    @AuraEnabled
    public static List<Clinic__c> findByName(String searchKey) {
        String name = '%' + (searchKey == null ? '' : searchKey) + '%';
        return [SELECT Id, Name, Clinic_Name__c, Other_Clinic_Details__c, Total_Pharmaceutical_Items__c
                FROM Clinic__c
                WHERE Clinic_Name__c LIKE :name OR Name LIKE :name
                ORDER BY Clinic_Name__c LIMIT 50];
    }

    // Items pharmaceutiques d'une clinique (detail)
    @AuraEnabled
    public static List<Pharmaceutical_Item__c> findItems(Id clinicId) {
        return [SELECT Id, Name, Drug_Name__c, Quantity_In_Stock__c, Dosage__c, Drug_Cost__c,
                       Method_of_Administration__c, Supplier__r.Supplier_Short_Name__c
                FROM Pharmaceutical_Item__c
                WHERE Clinic__c = :clinicId
                ORDER BY Drug_Name__c];
    }
}
