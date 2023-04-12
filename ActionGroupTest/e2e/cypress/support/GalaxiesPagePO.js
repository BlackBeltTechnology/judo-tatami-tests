export class GalaxiesPagePO {
  static URI = '/#/god/galaxies/table';
  filter = new GalaxiesPageFilter();
  view = new ViewGalaxy();

  getPageTitle() {
    return cy.get('#application-page-header-title');
  }

  getPageActions() {
    return cy.get('#page-layout-container div.css-11hlwqc:nth-child(1) > .MuiGrid-item button');
  }

  getRows() {
    return cy.get('#PageDefinitionActionGroupTestGodActionGroupTestGodGalaxiesTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  getCellContentForRow(element, columnName) {
    return cy.wrap(element).find(`div.MuiDataGrid-cell[data-field="${columnName}"] div.MuiDataGrid-cellContent`);
  }

  getSortBy(columnName) {
    return cy.get(`#PageDefinitionActionGroupTestGodActionGroupTestGodGalaxiesTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`);
  }
  
}


export class ViewGalaxy {
  openGalaxy() {
    cy.get('.css-1inm7gi :nth(1)').click();
  }

  checkGalaxyName() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName');
  }

  checkRealValue() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal');
  }

  checkConsteallationValue() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation');
  }

  checkMagnitudeValue() {
    return cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Magnitude');
  }

  checkOriginOfNameValue() {
    return cy.get('#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName');
  }

  checkNakedEye() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2NakedEye');
  }

  getNameValidationError(){
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName-helper-text');
  }

  getConstellationValidationError() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation-helper-text');
  }

  editPrimitiveCells() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').clear();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').type('Changed Name');
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal').click();
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal-false').click();
    cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered').type('03/27/2023 03:11 PM');
  }

  triggerValidationError() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').clear();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').clear();
  }

  resolveValidationError() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').type('Changed Name');
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').type('Changed Constellation');
  }

}

export class GalaxiesPageSort {
  sortByDescend() {
    // create ids for
    cy.get('.MuiDataGrid-menuIcon');
  }
}

export class GalaxiesPageFilter {
  open() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter').click();
  }

  nameLike(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="like"]').click();
    cy.get('#\\:r1b\\:').clear().type(value);
  }

  nameEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="equal"]').click();
    cy.get('#\\:r1q\\:').clear().type(value);
  }

  nameNotEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="notEqual"]').click();
    cy.get('#\\:r29\\:').clear().type(value);
  }

  magnitudeEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="equal"]').click();
    cy.get('#\\:r2o\\:').clear().type(value);
  }

  magnitudeLessThan(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="lessThan"]').click();
    cy.get('#\\:r37\\:').clear().type(value);
  }

  magnitudeGreaterThan(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="greaterThan"]').click();
    cy.get('#\\:r3m\\:').clear().type(value);
  }

  magnitudeLessThanOrEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="lessOrEqual"]').click();
    cy.get('#\\:r45\\:').clear().type(value);
  }

  magnitudeGreaterThanOrEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableMagnitudeFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="greaterOrEqual"]').click();
    cy.get('#\\:r4k\\:').clear().type(value);
  }

  clearName() {
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-close .mdi-close').click();
  }

  applyFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-apply').click();
  }

  cancelFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-cancel').click();
  }

  clearAllFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-clear-all').click();
  }
}
