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

    getNameFieldError() {
      return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName-helper-text');
    }

    getConstellationFieldError() {
      return cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation-helper-text');
    }

    createGalaxy(galaxyProps) {
      if(galaxyProps.name != '' && galaxyProps.name != null){
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type(galaxyProps.name);
      }

      if(galaxyProps.real != null) {
        cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
        cy.get(`li.css-1ia0ikd[data-value="${galaxyProps.real}"]`).click();
      }

      if(galaxyProps.constellation != '' && galaxyProps.constellation != null){
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type(galaxyProps.constellation);
      }
      
      if(galaxyProps.nakedEye != null) {
        cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormNakedEye').click();
        cy.get(`.css-1rv5ekw li[data-value="${galaxyProps.nakedEye}"]`).click();
      }

      if(galaxyProps.magnitude != null && galaxyProps.magnitude != null){
        cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(galaxyProps.magnitude);
      }

      if(galaxyProps.originOfName != '' && galaxyProps.originOfName != null) {
        cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormOriginOfName').type(galaxyProps.originOfName);
      }

      if(galaxyProps.discovered != '' && galaxyProps.discovered != null){
        cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type(galaxyProps.discovered);
      }
      
      if(galaxyProps.astronomerName != '' && galaxyProps.astronomerName != null){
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
