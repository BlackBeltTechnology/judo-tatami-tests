export class CreaturePagePO {
  getRows() {
    return cy.get(
      '#PageDefinitionActionGroupTestGodActionGroupTestGodCreaturesTable-data-grid .table-row',
    );
  }

  clickOnPlanet() {
    cy.get(
      '#NavigationToPageActionActionGroupTestGodActionGroupTestGodCreaturesViewActionGroupTestGodActionGroupTestViewCreaturePlanetButtonNavigate',
    ).click();
  }
}
