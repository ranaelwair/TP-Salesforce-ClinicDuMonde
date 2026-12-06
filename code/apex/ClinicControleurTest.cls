@isTest
private class ClinicControleurTest {
    @isTest
    static void testControleur() {
        Clinic__c c = new Clinic__c(Clinic_Name__c = 'Clinique Test Unitaire');
        insert c;
        Supplier__c s = new Supplier__c(Supplier_Short_Name__c = 'TESTSUP');
        insert s;
        insert new Pharmaceutical_Item__c(Clinic__c = c.Id, Supplier__c = s.Id,
                                          Drug_Name__c = 'Aspirine', Quantity_In_Stock__c = 20);
        Test.startTest();
        System.assert(ClinicControleur.findAll().size() >= 1);
        System.assertEquals(1, ClinicControleur.findByName('UNITAIRE').size());
        System.assertEquals(1, ClinicControleur.findItems(c.Id).size());
        Test.stopTest();
    }
}
