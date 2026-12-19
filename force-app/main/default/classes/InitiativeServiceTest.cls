@IsTest
private class InitiativeServiceTest {
    private static final String TEST_USERNAME_PREFIX = 'initiative.user.';

    // Apex runs DML and SOQL in user mode at this API version, so the tests run as a
    // user who gets access to Initiative__c from the Initiative_User permission set.
    @TestSetup
    static void createInitiativeUser() {
        Profile standardProfile = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1];
        User initiativeUser = new User(
            Alias = 'inituser',
            Email = 'initiative.user@example.com',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LastName = 'Initiative User',
            LocaleSidKey = 'en_US',
            ProfileId = standardProfile.Id,
            TimeZoneSidKey = 'GMT',
            Username = TEST_USERNAME_PREFIX + UserInfo.getOrganizationId() + '@example.com'
        );
        insert initiativeUser;

        PermissionSet initiativeAccess = [SELECT Id FROM PermissionSet WHERE Name = 'Initiative_User' LIMIT 1];
        insert new PermissionSetAssignment(
            AssigneeId = initiativeUser.Id,
            PermissionSetId = initiativeAccess.Id
        );
    }

    private static User getInitiativeUser() {
        String usernamePattern = TEST_USERNAME_PREFIX + '%';
        return [SELECT Id FROM User WHERE Username LIKE :usernamePattern LIMIT 1];
    }

    @IsTest
    static void newInitiativeIsPlanned() {
        System.runAs(getInitiativeUser()) {
            Initiative__c record = new Initiative__c(Name = 'Website Refresh', Start_Date__c = Date.today());
            insert record;
            record = [SELECT Status__c FROM Initiative__c WHERE Id = :record.Id];
            Assert.areEqual('Planned', record.Status__c, 'An empty Status should become Planned');
        }
    }

    @IsTest
    static void doneNeedsStartDate() {
        System.runAs(getInitiativeUser()) {
            Initiative__c record = new Initiative__c(Name = 'No Date', Status__c = 'Done');
            Database.SaveResult result = Database.insert(record, false);
            Assert.isFalse(result.isSuccess(), 'Done without a Start Date should fail');
            Assert.isTrue(
                result.getErrors()[0].getMessage().contains('Start Date is required'),
                'Should fail on the Start Date rule, but got: ' + result.getErrors()[0].getMessage()
            );
        }
    }
}
