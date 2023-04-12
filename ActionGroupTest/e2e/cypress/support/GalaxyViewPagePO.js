export class GalaxyViewPagePO {
    data = new GalaxyData();
    matters = new GalaxyMatters();
    stars = new GalaxyStars();
    discoverer = new GalaxyDiscoverer();

    getPageTitle() {
      return cy.get('#application-page-header-title');
    }

    openGalaxy() {
      cy.get('.css-1inm7gi :nth(1)').click();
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

export class GalaxyMatters {

  sortGalaxyMattersBy(columnName) {
    return cy.get(`#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`);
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

export class GalaxyDiscoverer {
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

export class GalaxyStars {
    getStars() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars');
    }

    getStarsRows() {
      return cy.get('#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
    }

}
