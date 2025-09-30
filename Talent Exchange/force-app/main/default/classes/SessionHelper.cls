public class SessionHelper {
    public static void validateSessions(List<Session__c> sessions) {
        for(Session__c s : sessions) {
            if(s.Mentor__c == null) {
                s.addError('Mentor must be selected');
            }
            if(s.Learner__c == null) {
                s.addError('Learner must be selected');
            }
            if(s.Session_Date_Time__c == null) {
                s.addError('Session Date & Time must be selected');
            }
        }
    }

    public static void sendNotifications(List<Session__c> sessions) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for(Session__c s : sessions) {
            if(s.Mentor__r.Email != null && s.Learner__r.Email != null) {
                Messaging.SingleEmailMessage emailToMentor = new Messaging.SingleEmailMessage();
                emailToMentor.setToAddresses(new String[] { s.Mentor__r.Email });
                emailToMentor.setSubject('New Session Assigned');
                emailToMentor.setPlainTextBody('A new session has been scheduled with learner: ' + s.Learner__r.Name);
                emails.add(emailToMentor);

                Messaging.SingleEmailMessage emailToLearner = new Messaging.SingleEmailMessage();
                emailToLearner.setToAddresses(new String[] { s.Learner__r.Email });
                emailToLearner.setSubject('Your Session is Scheduled');
                emailToLearner.setPlainTextBody('Your session with mentor: ' + s.Mentor__r.Name + ' is scheduled.');
                emails.add(emailToLearner);
            }
        }

        if(!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}