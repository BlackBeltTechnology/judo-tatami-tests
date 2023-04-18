export class CreaturePagePO {
  getRows() {
    return cy.get(
      '#PageDefinitionActionGroupTestGodActionGroupTestGodCreaturesTable-data-grid .MuiDataGrid-virtualScrollerRenderZone > .MuiDataGrid-row',
    );
  }

  clickOnPlanet() {
    cy.get(
      '#NavigationToPageActionActionGroupTestGodActionGroupTestGodCreaturesViewActionGroupTestGodActionGroupTestViewCreaturePlanetButtonNavigate',
    ).click();
  }
}
