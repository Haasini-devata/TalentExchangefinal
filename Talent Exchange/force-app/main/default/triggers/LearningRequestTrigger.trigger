trigger LearningRequestTrigger on Learning_Request__c (before insert, before update) {
    if(Trigger.isBefore) {
        if(Trigger.isInsert || Trigger.isUpdate) {
            LearningRequestHandler.handleBefore(Trigger.new);
        }
    }
}