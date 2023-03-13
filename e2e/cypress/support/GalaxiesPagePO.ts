export class GalaxiesPagePO {
  static URI = '/#/god/galaxies/table';
  filter = new GalaxiesPageFilter();

  getPageTitle() {
    return cy.get('.MuiTypography-h5');
  }

  getPageActions() {
    return cy.get('div.css-11hlwqc:nth-child(1) > .MuiGrid-item button');
  }

  getRows() {
    return cy.get('.MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  getCellContentForRow(element: any, columnName: string) {
    console.info(element);
    console.info(`.MuiDataGrid-cell[data-field="${columnName}"] .MuiDataGrid-cellContent`);
    return cy.wrap(element).find(`div.MuiDataGrid-cell[data-field="${columnName}"] div.MuiDataGrid-cellContent`);
  }

  getSortBy(columnName: string) {
    return cy.get(`div.MuiDataGrid-columnHeader[data-field="${columnName}"]`);
  }
}

export class GalaxiesPageFilter {
  open() {
    cy.get('.MuiButton-outlined').click();
  }

  nameLike(value) {
    cy.get('button.css-1kkdast:nth-child(1)').click();
    cy.get('#Name').click();
    cy.get('#operation').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="like"]').click();
    cy.get('#\\:r1b\\:').clear().type(value);
  }

  clearName() {
    cy.get('.mdi-close').click();
  }

  applyFilter() {
    cy.get('button.MuiButton-root:nth-child(2)').click();
  }

  cancelFilter() {
    cy.get('.css-162thge').click();
  }
}
