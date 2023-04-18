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
    return cy.get('#application-navigator div.MuiButtonBase-root.MuiListItemButton-root');
  }

  getMenuItemIconFor(element: any) {
    return cy.wrap(element).find('span.mdi');
  }

  getMenuItemLabelFor(element: any) {
    return cy.wrap(element).find('span.MuiTypography-root');
  }

  getGalaxiesMenuItem() {
    return cy.get('#application-navigator .MuiListItemButton-root:nth-child(1)');
  }

  visitGodGalaxies() {
    return cy.visit('/#/god/galaxies/table');
  }

  visitGodCreatures() {
    return cy.visit('/#/god/creatures/table');
  }
}
