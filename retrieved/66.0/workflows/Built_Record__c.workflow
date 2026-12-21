<?xml version="1.0" encoding="UTF-8"?>
<Workflow xmlns="http://soap.sforce.com/2006/04/metadata">
    <alerts>
        <fullName>Built_First_Alert</fullName>
        <ccEmails>first@example.com</ccEmails>
        <ccEmails>second@example.com</ccEmails>
        <description>Built first alert</description>
        <protected>false</protected>
        <recipients>
            <type>owner</type>
        </recipients>
        <senderType>CurrentUser</senderType>
        <template>NPSP_Email_Templates/NPSP_Opportunity_Acknowledgment</template>
    </alerts>
    <alerts>
        <fullName>Built_Second_Alert</fullName>
        <description>Built second alert</description>
        <protected>false</protected>
        <recipients>
            <type>owner</type>
        </recipients>
        <senderType>CurrentUser</senderType>
        <template>NPSP_Email_Templates/NPSP_Opportunity_Acknowledgment</template>
    </alerts>
    <fieldUpdates>
        <fullName>Built_Set_Count</fullName>
        <field>Count__c</field>
        <literalValue>1</literalValue>
        <name>Built Set Count</name>
        <notifyAssignee>false</notifyAssignee>
        <operation>Literal</operation>
        <protected>false</protected>
        <reevaluateOnChange>false</reevaluateOnChange>
    </fieldUpdates>
    <rules>
        <fullName>Built Amount Rule</fullName>
        <actions>
            <name>Built_First_Alert</name>
            <type>Alert</type>
        </actions>
        <actions>
            <name>Built_Set_Count</name>
            <type>FieldUpdate</type>
        </actions>
        <active>true</active>
        <criteriaItems>
            <field>Built_Record__c.Amount__c</field>
            <operation>greaterThan</operation>
            <value>100</value>
        </criteriaItems>
        <triggerType>onCreateOrTriggeringUpdate</triggerType>
    </rules>
</Workflow>
