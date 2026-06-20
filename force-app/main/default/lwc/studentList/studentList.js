import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getAllStudents from '@salesforce/apex/StudentWebController.getAllStudents';

export default class StudentList extends NavigationMixin(LightningElement) {
    students;
    error;
    isLoading = true;

    @wire(getAllStudents)
    wiredStudents({ error, data }) {
        this.isLoading = false;
        if (data) {
            this.students = { data };
            this.error = undefined;
        } else if (error) {
            this.error = error.body ? error.body.message : 'Erro desconhecido';
            this.students = undefined;
        }
    }

    get hasNoStudents() {
        return !this.isLoading && 
               (!this.students || !this.students.data || this.students.data.length === 0);
    }

    handleViewDetails(event) {
        const studentId = event.currentTarget.dataset.id;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: studentId,
                objectApiName: 'Student__c',
                actionName: 'view'
            }
        });
    }

    handleEdit(event) {
        const studentId = event.currentTarget.dataset.id;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: studentId,
                objectApiName: 'Student__c',
                actionName: 'edit'
            }
        });
    }

    handleNewStudent() {
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Student__c',
                actionName: 'new'
            }
        });
    }
}
