export class ApplicationPO {
  visitRoot() {
    return cy.visit('/');
  }

  url() {
    return cy.url();
  }

  getApplicationName() {
    return cy.get('p.MuiTypography-body1');
  }

  getPageTitle() {
    return cy.get('.MuiTypography-h5');
  }

  getMenuItems() {
    return cy.get('nav.MuiList-root div.MuiButtonBase-root.MuiListItemButton-root');
  }

  getMenuItemIconFor(element: any) {
    return cy.wrap(element).find('span.mdi');
  }

  getMenuItemLabelFor(element: any) {
    return cy.wrap(element).find('span.MuiTypography-root');
  }

  getGalaxiesMenuItem() {
    return cy.get('.MuiList-root .MuiListItemButton-root:nth-child(1)');
  }

  visitGodGalaxies() {
    return cy.visit('/#/god/galaxies/table');
  }
}
