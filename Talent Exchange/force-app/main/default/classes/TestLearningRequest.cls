@isTest
private class TestLearningRequest {
    @isTest
    static void testValidLearningRequest() {
        Skill__c testSkill = new Skill__c(Name = 'Salesforce');
        insert testSkill;
        Learning_Request__c lr = new Learning_Request__c(
            Requested_Skill__c = testSkill.Id
        );

        Test.startTest();
        insert lr; 
        Test.stopTest();
        Learning_Request__c insertedLr = [SELECT Id, Requested_Skill__c FROM Learning_Request__c WHERE Id = :lr.Id];
        System.assertEquals(lr.Id, insertedLr.Id, 'The Learning Request should be created.');
    }
}