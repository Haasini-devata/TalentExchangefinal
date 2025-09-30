import { LightningElement, wire } from 'lwc';
import getMentorPerformance from '@salesforce/apex/MentorPortalController.getMentorPerformance';

export default class MentorDashboard extends LightningElement {
    @wire(getMentorPerformance) 
    mentorData;
}