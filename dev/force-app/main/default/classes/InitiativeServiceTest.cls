@IsTest
private class InitiativeServiceTest {
    @IsTest
    static void newInitiativeIsPlanned() {
        Initiative__c record = new Initiative__c(Name = 'Website Refresh', Start_Date__c = Date.today());
        insert record;
        record = [SELECT Status__c FROM Initiative__c WHERE Id = :record.Id];
        Assert.areEqual('Planned', record.Status__c, 'An empty Status should become Planned');
    }
    @IsTest
    static void doneNeedsStartDate() {
        Initiative__c record = new Initiative__c(Name = 'No Date', Status__c = 'Done');
        Database.SaveResult result = Database.insert(record, false);
        Assert.isFalse(result.isSuccess(), 'Done without a Start Date should fail');
    }
}
