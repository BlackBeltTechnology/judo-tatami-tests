import { Galaxy } from "./Interfaces";

export class CreateGalaxyModal {
  defaultValues() {
    return cy.get(
      '.MuiInputBase-root.MuiFilledInput-root.MuiFilledInput-underline.MuiInputBase-colorSecondary.MuiInputBase-fullWidth.MuiInputBase-formControl.MuiInputBase-adornedStart.css-trsve input',
    );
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

  createGalaxy(galaxyProps: Galaxy) {
    if (galaxyProps.name != '' && galaxyProps.name != undefined) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormName').type(galaxyProps.name);
    }

    if (galaxyProps.real != undefined) {
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormReal').click();
      cy.get(`li.css-1ia0ikd[data-value="${galaxyProps.real}"]`).click();
    }

    if (galaxyProps.constellation != '' && galaxyProps.constellation != undefined) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormConstellation').type(
        galaxyProps.constellation,
      );
    }

    if (galaxyProps.nakedEye != undefined) {
      cy.get('#SwitchActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormNakedEye').click();
      cy.get(`.css-1rv5ekw li[data-value="${galaxyProps.nakedEye}"]`).click();
    }

    if (galaxyProps.magnitude != undefined) {
      cy.get('#NumericInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormMagnitude').type(
        galaxyProps.magnitude.toString(),
      );
    }

    if (galaxyProps.originOfName != '' && galaxyProps.originOfName != undefined) {
      cy.get('#TextInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormOriginOfName').type(
        galaxyProps.originOfName,
      );
    }

    if (galaxyProps.discovered != '' && galaxyProps.discovered != undefined) {
      cy.get('#DateTimeInputActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormDiscovered').type(
        galaxyProps.discovered,
      );
    }

    if (galaxyProps.astronomerName != '' && galaxyProps.astronomerName != undefined) {
      cy.get('#LinkActionGroupTestGodActionGroupTestGodGalaxiesCreateDefaultFormAstronomer').click();
      cy.contains(`${galaxyProps.astronomerName}`).click();
      cy.get('#RelationTypeActionGroupTestGodActionGroupTestViewGalaxyAstronomer-action-submit').click();
    }

    cy.get(
      '#CreateActionActionGroupTestGodActionGroupTestGodGalaxiesTableActionGroupTestGodActionGroupTestGodGalaxiesPageCreate-action-form-action-create',
    ).click();
  }

  closeErrorsSnackBar() {
    cy.get('.css-1t674zn').click();
  }
}
