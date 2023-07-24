export class ApplicationPO {
  visitRoot() {
    return cy.visit('/');
  }

  url() {
    return cy.url();
  }
  getApplicationName() {
    return cy.get('#application-name');
  }

  getPageTitle() {
    return cy.get('#application-page-header-title');
  }

  getMenuItems() {
    return cy.get('#application-navigator div.navigation-item');
  }

  getMenuItemIconFor(element: HTMLElement) {
    return cy.wrap(element).find('div.navigation-item-icon > span');
  }

  getMenuItemLabelFor(element: HTMLElement) {
    return cy.wrap(element).find('span.navigation-item-label');
  }

  getGalaxiesMenuItem() {
    return cy.get('#NavigationItemActionGroupTestGodActionGroupTestGodNavigationControllerActionGroupTestGodGalaxiesNavigationItem');
  }

  visitGodGalaxies() {
    return cy.visit('/#/god/galaxies/table');
  }

  visitGodCreatures() {
    return cy.visit('/#/god/creatures/table');
  }

  confirmDelete() {
    cy.get('#row-delete-action-action-confirm').click();
  }

  closeSnackbar() {
    return cy.get('.mdi-close');
  }
}
