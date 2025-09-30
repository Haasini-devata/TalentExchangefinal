trigger SessionTrigger1 on Session__c (before insert, before update, after insert) {
    if(Trigger.isBefore) {
        if(Trigger.isInsert || Trigger.isUpdate) {
            SessionHandler.handleBefore(Trigger.new);
        }
    }
    if(Trigger.isAfter) {
        if(Trigger.isInsert) {
            SessionHandler.handleAfterInsert(Trigger.new);
        }
    }
}