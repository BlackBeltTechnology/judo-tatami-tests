export class HeaderPO {
    delete() {
        cy.get('#page-action-delete').click();
    }

    openCreateModal() {
        cy.get('#page-action-create').click();
    }

    edit(){
        cy.get('#page-action-edit').click();
    }

    save() {
      cy.get('#page-action-edit-save').click();
    }
}