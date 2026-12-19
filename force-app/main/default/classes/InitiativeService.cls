public with sharing class InitiativeService {
    public static void applyDefaults(List<Initiative__c> records) {
        for (Initiative__c record : records) {
            if (String.isBlank(record.Status__c)) {
                record.Status__c = 'Planned';
            }
        }
    }
    public static void validate(List<Initiative__c> records) {
        for (Initiative__c record : records) {
            if (record.Status__c == 'Done' && record.Start_Date__c == null) {
                record.Start_Date__c.addError('Start Date is required before marking an Initiative Done.');
            }
        }
    }
}