export class GalaxiesPagePO {
  static URI = '/#/god/galaxies/table';
  filter = new GalaxiesPageFilter();
  create = new CreateGalaxy();
  view = new ViewGalaxy();
  creatureView = new Creatures();
  astronomerEditor = new AstronomerEditor();
  planet = new Planets();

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

  sortGalaxyMattersBy(columnName) {
    return cy.get(`#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`);
  }
  
}


export class ViewGalaxy {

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
    this.clickOnEdit();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').clear();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').type('Changed Name');
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal').click();
    cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal-false').click();
    cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered').type('03/27/2023 03:11 PM');
    this.clickOnSave();
  }

  triggerValidationError() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').clear();
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').clear();
  }

  resolveValidationError() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').type('Changed Name');
    cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').type('Changed Constellation');
  }

  navigateToMatterViewPage() {
    cy.get('#NavigationToPageActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyMatterButtonNavigate').click();
  }

  addToListOfMatters() {
    cy.get('#page-action-add').click();
    cy.get('.PrivateSwitchBase-input.css-1m9pwf3:nth(4)').click();
    cy.get('#AddActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageAdd-action-submit').click();
  }

  removeFromListOfMetters() {
    cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyMatter').click();
    cy.get('#RemoveActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterRowRemove').click();
  }

  getRows() {
    return cy.get('#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  openMatterFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter').click();
  }

  applyMatterFilter() {
    cy.get("#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-action-apply").click();
  }

  clearAllMatterFilter() {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter').click();
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-action-clear-all').click();
  }

  filterMassEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="equal"]').click();
    cy.get('#\\:r2d\\:').clear().type(value);
  }

  filterMassLessThan(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="lessThan"]').click();
    cy.get('#\\:r2s\\:').clear().type(value);
  }

  filterMassGreaterThan(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="greaterThan"]').click();
    cy.get('#\\:r3b\\:').clear().type(value);
  }

  filterMassLessThanOrEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="lessOrEqual"]').click();
    cy.get('#\\:r3q\\:').clear().type(value);
  }

  filterMassGreaterThanOrEqual(value) {
    cy.get('#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator').click();
    cy.get('li.MuiButtonBase-root.MuiMenuItem-root[data-value="greaterOrEqual"]').click();
    cy.get('#\\:r49\\:').clear().type(value);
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

// TODO: put it into another helper .js file
export class Creatures {
  getRows() {
    return cy.get('#PageDefinitionActionGroupTestGodActionGroupTestGodCreaturesTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  clickOnPlanet() {
    cy.get('#NavigationToPageActionActionGroupTestGodActionGroupTestGodCreaturesViewActionGroupTestGodActionGroupTestViewCreaturePlanetButtonNavigate').click();
  }
}

export class AstronomerEditor {
  editAstronomer() {
    cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').clear();
    cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').type('Max TengMark Edited');
    cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').clear();
    cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').type('03/10/1950');
  }

  getAstronomerName() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName');
  }

  getAstronomersBornDate() {
    return cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn');
  }
}

export class Planets {
  getRows() {
    return cy.get('#TableActionGroupTestGodActionGroupTestViewGalaxyStarsViewDefaultViewPlanetsLabelWrapperPlanets .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  clickOnCreateLife() {
    cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateLifeButtonCallOperation').click();
  }

  clickOnDestroyLife() {
    cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupDestroyLife').click();
  }

  clickOnCreateCreatures() {
    cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
  }

  getDefaultId() {
    return cy.get('#NumericInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormId');
  }

  getDefaultName() {
    return cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName');
  }

  triggerValidationError() {
    this.getDefaultId().clear();
  }

  createCreature() {
    cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
  }

  createCreatures() {
    cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
    cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName').clear().type('Creature1');
    cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
    cy.get('#ButtonActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroupActionGroupCreateCreature').click();
    cy.get('#TextInputActionGroupTestGodActionGroupTestViewPlanetCreateCreatureInputDefaultFormName').clear().type('Creature2');
    cy.get('#CallOperationActionActionGroupTestGodActionGroupTestViewStarPlanetsViewActionGroupTestGodActionGroupTestViewPlanetCreateCreatureButtonCallOperation-action-form-action-submit').click();
  }

  getRowsOfCreatures() {
    return cy.get('#TableActionGroupTestGodActionGroupTestViewStarPlanetsViewDefaultViewGroup2RightCreaturesLabelWrapperCreatures .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
  }

  sortByName() {
    cy.get('.MuiButtonBase-root.MuiIconButton-root.MuiIconButton-sizeSmall.css-lawd66:nth(0)').click();
  }
}
