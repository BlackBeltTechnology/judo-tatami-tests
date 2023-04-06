export class CreateGalaxyModal {
    defaultValues() {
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

    createGalaxyForCheckAccessViewPage() {
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type('AAsD-99');
      cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(5);
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal-true').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type('Maia Borealis');
      cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type('03/29/2023 03:11 PM');
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
    }

    createGalaxyForAstronomer() {
      cy.get('#page-action-create').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type('AAsD-99');
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type('Maia Borealis');
      cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormAstronomer').click();
      cy.get('.PrivateSwitchBase-input.css-1m9pwf3:nth(2)').click();
      cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-action-submit').click();
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
    }

    createGalaxyWithStarForTest() {
      cy.get('#page-action-create').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type('AsD-99');
      cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(5);
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal-true').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type('Maia Borealis');
      cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type('03/29/2023 03:11 PM');
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate').click();
      cy.get('#TextInputActionGroupTestGodActionGroupTestViewGalaxyStarsCreateDefaultFormName').type('star');
      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesViewActionGroupTestGodActionGroupTestViewGalaxyStarsTableCreate-action-form-action-create').click();
    }

//    testStarSort() {
//      cy.get('.MuiSvgIcon-root.MuiSvgIcon-fontSizeSmall.css-1k33q06').click();
//      cy.get('.MuiButtonBase-root.MuiMenuItem-root.MuiMenuItem-gutters.MuiMenuItem-root.MuiMenuItem-gutters.css-1ia0ikd').click();
//    }

    closeErrorsSnackBar() {
      cy.get('.css-ryjt5g').click();
    }

//    getRows() {
//      return cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row');
//    }

}