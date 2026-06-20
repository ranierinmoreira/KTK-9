import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

export default class StudentForm extends NavigationMixin(LightningElement) {
    
    handleSuccess() {
        const evt = new ShowToastEvent({
            title: 'Sucesso!',
            message: 'Aluno cadastrado com sucesso',
            variant: 'success',
        });
        this.dispatchEvent(evt);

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

    handleError(event) {
        const evt = new ShowToastEvent({
            title: 'Erro',
            message: 'Erro ao salvar aluno: ' + event.detail.detail,
            variant: 'error',
        });
        this.dispatchEvent(evt);
    }

    handleCancel() {
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: 'Student__c',
                actionName: 'list'
            }
        });
    }
}
