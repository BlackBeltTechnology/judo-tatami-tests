export class GalaxiesPagePO {
  static URI = '/#/god/galaxies/table';
  filter = new GalaxiesPageFilter();
  create = new CreateGalaxy();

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

export class CreateGalaxy {
  open() {
    cy.get('#page-action-create').click();
  }

  defaultValues() {
    // create id
    return cy.get('.MuiInputBase-root.MuiFilledInput-root.MuiFilledInput-underline.MuiInputBase-colorSecondary.MuiInputBase-fullWidth.MuiInputBase-formControl.MuiInputBase-adornedStart.css-trsve input');
  }

  nameDefaultValue() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName');
  }

  realDefaultValue() {
    return cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal');
  }

  magnitudeDefaultValue() {
    return cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude');
  }

  discoveredDefaultValue() {
    return cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered');
  }

  astronomerDefaultValue() {
    return cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormAstronomer');
  }

  clickCreateWithUnfilledMandatoryAtributes() {
    cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
  }

  getNameFieldError() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName-helper-text');
  }

  getConstellationFieldError() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation-helper-text');
  }

  createGalaxy() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type('AsD-99');
    cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(5);
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal-true').click();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type('Maia Borealis');
    cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type('03/29/2023 03:11 PM');
    cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
  }

  deleteGalaxy() {
    cy.get('#page-action-delete').click();
  }

  closeErrorsSnackBar() {
    cy.get('.css-ryjt5g').click();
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

  clearName() {
    cy.get('#FilterActionGroupTestGodActionGroupTestGodGalaxiesTableDefaultGalaxiesTableNameFilter-close .mdi-close').click();
  }

  applyFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-apply').click();
  }

  cancelFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageFilter-filter-action-cancel').click();
  }
}
