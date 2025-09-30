public with sharing class MentorPortalController {

    @AuraEnabled(cacheable=true)
    public static List<MentorPerformanceWrapper> getMentorPerformance() {
        List<MentorPerformanceWrapper> result = new List<MentorPerformanceWrapper>();
        
        // Simplified query - no relationship fields needed
        List<Mentor_Metric__c> metrics = [
            SELECT Mentor_Ref__c, 
                   Avg_Feedback_Rating__c, 
                   Total_Sessions_Taught__c, 
                   Performance_Score__c
            FROM Mentor_Metric__c
            ORDER BY Performance_Score__c DESC
        ];
        
        for(Mentor_Metric__c m : metrics) {
            result.add(new MentorPerformanceWrapper(
                m.Mentor_Ref__c,
                m.Avg_Feedback_Rating__c,
                m.Total_Sessions_Taught__c,
                m.Performance_Score__c
            ));
        }
        return result;
    }
    
    public class MentorPerformanceWrapper {
        @AuraEnabled public Id mentorId;
        @AuraEnabled public Decimal avgRating;
        @AuraEnabled public Decimal totalSessions;
        @AuraEnabled public Decimal performanceScore;
        
        // Simplified constructor - only 4 parameters now
        public MentorPerformanceWrapper(Id mentorId, Decimal avgRating, Decimal totalSessions, Decimal performanceScore){
            this.mentorId = mentorId;
            this.avgRating = avgRating;
            this.totalSessions = totalSessions;
            this.performanceScore = performanceScore;
        }
    }

    // Session Status method remains unchanged...
}