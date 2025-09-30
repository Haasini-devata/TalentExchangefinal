public class SessionHandler {
    public static void handleBefore(List<Session__c> sessions) {
        SessionHelper.validateSessions(sessions);
    }

    public static void handleAfterInsert(List<Session__c> sessions) {
        SessionHelper.sendNotifications(sessions);
    }
}