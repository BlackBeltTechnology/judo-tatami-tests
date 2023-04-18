import { numberComparisons, stringComparisons } from "./ComparisonTypes";

export class GalaxiesPagePO {
  static URI = '/#/god/galaxies/table';
  filter = new GalaxiesPageFilter();

  getPageTitle() {
    return cy.get('#application-page-header-title');
  }

  getPageActions() {
    return cy.get('#page-layout-container div.css-11hlwqc:nth-child(1) > .MuiGrid-item button');
  }

  getRows() {
    return cy.get(
      '#PageDefinitionActionGroupTestGodActionGroupTestGodGalaxiesTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  getCellContentForRow(element: HTMLElement, columnName: string) {
    return cy.wrap(element).find(`div.MuiDataGrid-cell[data-field="${columnName}"] div.MuiDataGrid-cellContent`);
  }

  getSortBy(columnName: string) {
    return cy.get(
      `#PageDefinitionActionGroupTestGodActionGroupTestGodGalaxiesTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`,
    );
  }

  openGalaxy(name: string) {
    cy.get('.MuiDataGrid-cellContent').contains(`${name}`).click();
  }
}

export class GalaxiesPageFilter {
  nameInputFields: Record<string, string> = {
    like: '#\\:r1b\\:',
    equal: '#\\:r1q\\:',
    notEqual: '#\\:r29\\:',
  };

  magnitudeInputFields: Record<string, string>  = {
    equal: '#\\:r2o\\:',
    lessThan: '#\\:r37\\:',
    greaterThan: '#\\:r3m\\:',
    lessOrEqual: '#\\:r45\\:',
    greaterOrEqual: '#\\:r4k\\:',
  };

  open() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter',
    ).click();
  }

  filterName(value: string, comparison: stringComparisons) {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown',
    ).click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-operator').click();
    cy.get(`li.MuiButtonBase-root.MuiMenuItem-root[data-value="${comparison}"]`).click();
    cy.get(this.nameInputFields[comparison]).clear().type(value);
  }

  filterMagnitude(value: number, comparison: numberComparisons) {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown',
    ).click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get(
      '#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator',
    ).click();
    cy.get(`li.MuiButtonBase-root.MuiMenuItem-root[data-value="${comparison}"]`).click();
    cy.get(this.magnitudeInputFields[comparison]).clear().type(value.toString());
  }

  clearName() {
    cy.get(
      '#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-close .mdi-close',
    ).click();
  }

  applyFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-apply',
    ).click();
  }

  cancelFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-cancel',
    ).click();
  }

  clearAllFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-clear-all',
    ).click();
  }
}
