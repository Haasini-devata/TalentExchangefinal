public class LearningRequestHelper {
    public static void validateRequests(List<Learning_Request__c> requests) {
        for (Learning_Request__c req : requests) {
            if (req.Requested_Skill__c == null) {
                req.addError('Requested Skill must be selected');
            }

        }
    }
}