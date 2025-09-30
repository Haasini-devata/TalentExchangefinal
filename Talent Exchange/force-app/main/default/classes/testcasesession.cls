@isTest
private class testcasesession {
    @isTest
    static void testSessionValidation() {

        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User' LIMIT 1];

        User mentor = new User(
            FirstName = 'Mentor',
            LastName = 'Test',
            Email = 'mentortest' + System.currentTimeMillis() + '@example.com',
            Username = 'mentortest' + System.currentTimeMillis() + '@example.com',
            Alias = 'mentr',
            TimeZoneSidKey = 'GMT',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            ProfileId = p.Id,
            LanguageLocaleKey = 'en_US'
        );
        insert mentor;

        User learner = new User(
            FirstName = 'Learner',
            LastName = 'Test',
            Email = 'learner' + System.currentTimeMillis() + '@example.com',
            Username = 'learner' + System.currentTimeMillis() + '@example.com',
            Alias = 'lear',
            TimeZoneSidKey = 'GMT',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            ProfileId = p.Id,
            LanguageLocaleKey = 'en_US'
        );
        insert learner;

        Session__c s = new Session__c(
            Mentor__c = mentor.Id,
            Learner__c = learner.Id,
            Session_Date_Time__c = System.now()
        );

        Test.startTest();
        insert s;
        Test.stopTest();
        Session__c insertedSession = [SELECT Id, Mentor__c, Learner__c FROM Session__c WHERE Id = :s.Id];
        System.assertEquals(mentor.Id, insertedSession.Mentor__c, 'Mentor should match');
        System.assertEquals(learner.Id, insertedSession.Learner__c, 'Learner should match');
    }
}