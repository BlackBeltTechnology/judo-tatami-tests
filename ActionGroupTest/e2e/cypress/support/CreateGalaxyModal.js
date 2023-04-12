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

    createGalaxy(galaxyProps) {
      if(galaxyProps.name != ''){
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type(galaxyProps.name);
      }

      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
      cy.get(`li.css-1ia0ikd[data-value="${galaxyProps.real}"]`).click();

      if(galaxyProps.constellation != ''){
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type(galaxyProps.constellation);
      }
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormNakedEye').click();
      cy.get(`.css-1rv5ekw li[data-value="${galaxyProps.nakedEye}"]`).click();

      if(galaxyProps.magnitude != null){
        cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(galaxyProps.magnitude);
      }

      if(galaxyProps.originOfName != '') {
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormOriginOfName').type(galaxyProps.originOfName);
      }

      if(galaxyProps.discovered != ''){
        cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type(galaxyProps.discovered);
      }
      
      if(galaxyProps.astronomerName != ''){
        cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormAstronomer').click();
        cy.contains(`${galaxyProps.astronomerName}`).click();
        cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-action-submit').click();
      }

      cy.get('#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create').click();
    }

    closeErrorsSnackBar() {
      cy.get('.css-1t674zn').click();
    }

}
