trigger InitiativeTrigger on Initiative__c (before insert, before update) {
    InitiativeService.applyDefaults(Trigger.new);
    InitiativeService.validate(Trigger.new);
}