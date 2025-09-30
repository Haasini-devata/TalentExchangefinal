global class MentorMetricsBatch implements Database.Batchable<SObject>, Schedulable {

    global Database.QueryLocator start(Database.BatchableContext BC) {
        // Get all sessions (we’ll group by mentor in memory)
        return Database.getQueryLocator([
            SELECT Id, Mentor__c
            FROM Session__c
            WHERE Mentor__c != null
        ]);
    }

    global void execute(Database.BatchableContext BC, List<Session__c> scope) {
        Map<Id, List<Session__c>> mentorToSessions = new Map<Id, List<Session__c>>();

        // Group sessions by mentor
for (Session__c s : scope) {
    if (!mentorToSessions.containsKey(s.Mentor__c)) {
        mentorToSessions.put(s.Mentor__c, new List<Session__c>());
    }
    mentorToSessions.get(s.Mentor__c).add(s);
}


        List<Mentor_Metric__c> metricsToInsert = new List<Mentor_Metric__c>();

        for (Id mentorId : mentorToSessions.keySet()) {
            List<Session__c> sessions = mentorToSessions.get(mentorId);
            Integer totalSessions = sessions.size();

            // Get feedback for these sessions
            List<Feedback__c> feedbacks = [
                SELECT Rating__c
                FROM Feedback__c
                WHERE Related_Session__c IN :sessions
            ];

            Decimal sumRating = 0;
            for (Feedback__c f : feedbacks) {
                sumRating += f.Rating__c;
            }

            Decimal avgRating = (feedbacks.size() > 0) ? (sumRating / feedbacks.size()) : 0;
            Integer perfScore = Math.round((avgRating / 5) * 100);

            String category;
            if (perfScore >= 85) category = 'Top Mentor';
            else if (perfScore >= 65) category = 'Improving Mentor';
            else category = 'Needs Support';

            // Create Mentor Metrics record
            Mentor_Metric__c metric = new Mentor_Metric__c();
            metric.Mentor_Ref__c = mentorId;
            metric.Total_Sessions_Taught__c = totalSessions;
            metric.Avg_Feedback_Rating__c = avgRating;
            metric.Performance_Score__c = perfScore;
            metric.Category__c = category;

            metricsToInsert.add(metric);
        }

        if (!metricsToInsert.isEmpty()) {
            insert metricsToInsert; // Use insert instead of upsert
        }
    }

    global void finish(Database.BatchableContext BC) {
        System.debug('Mentor metrics batch finished.');
    }

    // Schedulable interface method
    global void execute(SchedulableContext sc) {
        Database.executeBatch(this, 50);
    }
}