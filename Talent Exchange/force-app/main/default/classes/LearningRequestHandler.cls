public class LearningRequestHandler {
    public static void handleBefore(List<Learning_Request__c> requests) {
        LearningRequestHelper.validateRequests(requests);
    }
}