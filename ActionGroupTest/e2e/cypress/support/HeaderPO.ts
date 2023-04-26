export class HeaderPO {
  delete() {
    cy.get('#page-action-delete').click();
  }

  openCreateModal() {
    cy.get('#page-action-create').click();
  }

  save() {
    cy.get('#page-action-edit-save').click();
  }

  pageBack() {
    cy.get('#navigate-back-button').click();
  }
}
