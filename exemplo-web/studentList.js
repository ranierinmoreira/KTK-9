/**
 * Lightning Web Component - JavaScript Controller
 * Este arquivo contém a lógica do componente
 */
import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getAllStudents from '@salesforce/apex/StudentWebController.getAllStudents';

export default class StudentList extends NavigationMixin(LightningElement) {
    // Propriedades reativas
    students;
    error;
    isLoading = true;

    // Wire service - busca dados automaticamente do Apex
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

    // Computed property - verifica se não há alunos
    get hasNoStudents() {
        return !this.isLoading && 
               (!this.students || !this.students.data || this.students.data.length === 0);
    }

    // Handler para ver detalhes
    handleViewDetails(event) {
        const studentId = event.currentTarget.dataset.id;
        // Navegar para página de detalhes
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: studentId,
                objectApiName: 'Student__c',
                actionName: 'view'
            }
        });
    }

    // Handler para editar
    handleEdit(event) {
        const studentId = event.currentTarget.dataset.id;
        // Navegar para página de edição
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: studentId,
                objectApiName: 'Student__c',
                actionName: 'edit'
            }
        });
    }

    // Handler para novo aluno
    handleNewStudent() {
        // Navegar para criar novo registro
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Student__c',
                actionName: 'new'
            }
        });
    }
}
