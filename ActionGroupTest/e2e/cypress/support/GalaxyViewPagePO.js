export class GalaxyViewPagePO {
    data = new GalaxyData();
    matters = new GalaxyMatters();
    stars = new GalaxyStars();
    discoverer = new GalaxyDiscoverer();

    getPageTitle() {
      return cy.get('#application-page-header-title');
    }
}

export class GalaxyData {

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

  editPrimitiveCells(galaxyProps) {

    //cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal').click();
    //cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered').type('03/27/2023 03:11 PM');
  
    if(galaxyProps.name != '' && galaxyProps.name != null){
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').clear();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName').type(galaxyProps.name);
    }

    if(galaxyProps.constellation != '' && galaxyProps.constellation != null){
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').clear();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation').type(galaxyProps.constellation);
    }

    if(galaxyProps.magnitude != null && galaxyProps.magnitude != null){
      cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Magnitude').type('{selectall}').type(galaxyProps.magnitude);
    }

    if(galaxyProps.originOfName != '' && galaxyProps.originOfName != null) {
      cy.get('#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName').clear();
      cy.get('#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName').type(galaxyProps.originOfName);
    }

    if(galaxyProps.discovered != '' && galaxyProps.discovered != null){
      cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered').clear();
      cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered').type(galaxyProps.discovered);
    }
    
    /*if(galaxyProps.astronomerName != ''){
      cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererAstronomer').click();
      cy.contains(`${galaxyProps.astronomerName}`).click();
      cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-action-submit').click();
    }*/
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

export class GalaxyMatters {

  sortGalaxyMattersBy(columnName) {
    return cy.get(`#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`);
  }

  navigateToMatterViewPage() {
    cy.get('#NavigationToPageActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyMatterButtonNavigate').click();
  }

  addToListOfMatters(matter) {
    cy.get('#page-action-add').click();
    cy.get(`.PrivateSwitchBase-input.css-1m9pwf3:nth(${matter})`).click();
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

export class GalaxyDiscoverer {
    editAstronomer(astronomer) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').clear();
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').type(astronomer.name);
      cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').clear();
      cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').type(astronomer.dateOfBirth);
    }
  
    getAstronomerName() {
      return cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName');
    }
  
    getAstronomersBornDate() {
      return cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn');
    }
}   

export class GalaxyStars {
    getStars() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars');
    }

    getStarsRows() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
    }

    createStar(name) {
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyStarsCreateDefaultFormName').type(name);
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate-action-form-action-create').click();
    }

}
