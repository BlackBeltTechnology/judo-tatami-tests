import { Astronomer, Galaxy, Star } from "./Interfaces";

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
  getGalaxyName() {
    return cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName',
    );
  }

  getRealValue() {
    return cy.get(
      '#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupReal',
    );
  }

  getConsteallationValue() {
    return cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation',
    );
  }

  getMagnitudeValue() {
    return cy.get(
      '#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Magnitude',
    );
  }

  getOriginOfNameValue() {
    return cy.get(
      '#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName',
    );
  }

  getNakedEye() {
    return cy.get(
      '#SwitchActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2NakedEye',
    );
  }

  getNameValidationError() {
    return cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName-helper-text',
    );
  }

  getConstellationValidationError() {
    return cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation-helper-text',
    );
  }

  editPrimitiveCells(galaxyProps: Galaxy) {
    if (galaxyProps.name != '' && galaxyProps.name != undefined) {
      cy.get(
        '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName',
      ).clear();
      cy.get(
        '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName',
      ).type(galaxyProps.name);
    }

    if (galaxyProps.constellation != '' && galaxyProps.constellation != undefined) {
      cy.get(
        '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation',
      ).clear();
      cy.get(
        '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation',
      ).type(galaxyProps.constellation);
    }

    if (galaxyProps.magnitude != undefined && galaxyProps.magnitude != undefined) {
      cy.get(
        '#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Magnitude',
      )
        .type('{selectall}')
        .type(galaxyProps.magnitude.toString());
    }

    if (galaxyProps.originOfName != '' && galaxyProps.originOfName != undefined) {
      cy.get(
        '#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName',
      ).clear();
      cy.get(
        '#TextAreaActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2OriginOfName',
      ).type(galaxyProps.originOfName);
    }

    if (galaxyProps.discovered != '' && galaxyProps.discovered != undefined) {
      cy.get(
        '#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered',
      ).clear();
      cy.get(
        '#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererDiscovered',
      ).type(galaxyProps.discovered);
    }

    // Can not change an astronomers date of birth
    /*if(galaxyProps.astronomerName != ''){
      cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupDiscovererLabelWrapperDiscovererAstronomer').click();
      cy.contains(`${galaxyProps.astronomerName}`).click();
      cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-action-submit').click();
    }*/
  }

  triggerValidationError() {
    cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName',
    ).clear();
    cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation',
    ).clear();
  }

  resolveValidationError() {
    cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2GroupName',
    ).type('Changed Name');
    cy.get(
      '#TextInputActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroup2LabelWrapperGroup2Constellation',
    ).type('Changed Constellation');
  }
}

export class GalaxyMatters {
  massInputFields: {[key: string]: string} = {
    equal: '#\\:r2d\\:',
    lessThan: '#\\:r2s\\:',
    greaterThan: '#\\:r3b\\:',
    lessOrEqual: '#\\:r3q\\:',
    greaterOrEqual: '#\\:r49\\:',
  };

  sortGalaxyMattersBy(columnName: string) {
    return cy.get(
      `#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid div.MuiDataGrid-columnHeader[data-field="${columnName}"]`,
    );
  }

  navigateToMatterViewPage() {
    cy.get(
      '#NavigationToPageActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyMatterButtonNavigate',
    ).click();
  }

  addToListOfMatters(matter: number) {
    cy.get('#page-action-add').click();
    cy.get(`.PrivateSwitchBase-input.css-1m9pwf3:nth(${matter})`).click();
    cy.get(
      '#AddActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageAdd-action-submit',
    ).click();
  }

  removeFromListOfMatters(matter: number) {
    cy.get(`#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyMatter:nth(${matter})`).click();
    cy.get(
      '#RemoveActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterRowRemove',
    ).click();
  }

  getRows() {
    return cy.get(
      '#PageDefinitionActionGroupTestGodActionGroupTestViewGalaxyMatterTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  openMatterFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter',
    ).click();
  }

  applyMatterFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-action-apply',
    ).click();
  }

  clearAllMatterFilter() {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter',
    ).click();
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-action-clear-all',
    ).click();
  }

  filterMass(value: number, comparison: string) {
    cy.get(
      '#FilterActionActionGroupTestGodActionGroupTestViewGalaxyMatterTableActionGroupTestGodActionGroupTestViewGalaxyMatterPageFilter-filter-dropdown',
    ).click();
    cy.get('#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter').click();
    cy.get(
      '#FilterActionGroupTestGodActionGroupTestViewGalaxyMatterTableDefaultMatterTableMassFilter-operator',
    ).click();
    cy.get(`li.MuiButtonBase-root.MuiMenuItem-root[data-value="${comparison}"]`).click();
    cy.get(this.massInputFields[comparison]).clear().type(value.toString());
  }
}

export class GalaxyDiscoverer {
  editAstronomer(astronomer: Astronomer) {
    if(astronomer.name != undefined && astronomer.name != ''){
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').clear();
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewName').type(
        astronomer.name,
      );
    }

    if(astronomer.dateOfBirth != undefined && astronomer.dateOfBirth != '') {
      cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').clear();
      cy.get('#DateInputActionGroupTestGodActionGroupTestViewGalaxyAstronomerViewDefaultTransferObjectViewBorn').type(
        astronomer.dateOfBirth,
      );
    }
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
    return cy.get(
      '#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars',
    );
  }

  getStarsRows() {
    return cy.get(
      '#TableActionGroupTestGodActionGroupTestGodGalaxiesViewDefaultViewGroupGroupLabelWrapperGroupStarsLabelWrapperStars .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  createStar(star: Star) {
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate',
    ).click();
    if(star.name != undefined && star.name != ''){
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyStarsCreateDefaultFormName').type(star.name);
    }
    
    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate-action-form-action-create',
    ).click();
  }
}
