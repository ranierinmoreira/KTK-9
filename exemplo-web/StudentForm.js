/**
 * Lightning Web Component - Formulário
 */
import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

export default class StudentForm extends NavigationMixin(LightningElement) {
    
    // Handler de sucesso
    handleSuccess(event) {
        const evt = new ShowToastEvent({
            title: 'Sucesso!',
            message: 'Aluno cadastrado com sucesso',
            variant: 'success',
        });
        this.dispatchEvent(evt);

        // Navegar para a lista após salvar
        setTimeout(() => {
            this[NavigationMixin.Navigate]({
                type: 'standard__objectPage',
                attributes: {
                    objectApiName: 'Student__c',
                    actionName: 'list'
                }
            });
        }, 1000);
    }

    // Handler de erro
    handleError(event) {
        const evt = new ShowToastEvent({
            title: 'Erro',
            message: 'Erro ao salvar aluno: ' + event.detail.detail,
            variant: 'error',
        });
        this.dispatchEvent(evt);
    }

    // Handler de cancelar
    handleCancel() {
        // Voltar para lista
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Student__c',
                actionName: 'list'
            }
        });
    }
}
