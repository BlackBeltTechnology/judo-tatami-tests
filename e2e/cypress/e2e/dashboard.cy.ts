import { ApplicationPO } from '../support/ApplicationPO';

describe('Dashboard', () => {
  let application: ApplicationPO;

  before(() => {
    application = new ApplicationPO();
  });

  it('Initial load', () => {
    application.visitRoot();

    application.getApplicationName().should('have.text', 'God');
  });

  it('Menu items are present', () => {
    application.visitRoot();

    application
      .getMenuItems()
      .should('have.length', 4)
      .then((items) => {
        application.getMenuItemIconFor(items[0]).should('have.class', 'mdi-octagram-outline');
        application.getMenuItemLabelFor(items[0]).should('have.text', 'Galaxies');

        application.getMenuItemIconFor(items[1]).should('have.class', 'mdi-unicorn-variant');
        application.getMenuItemLabelFor(items[1]).should('have.text', 'Creatures');

        application.getMenuItemIconFor(items[2]).should('have.class', 'mdi-scatter-plot');
        application.getMenuItemLabelFor(items[2]).should('have.text', 'Matter');

        application.getMenuItemIconFor(items[3]).should('have.class', 'mdi-earth');
        application.getMenuItemLabelFor(items[3]).should('have.text', 'Earth');
      });
  });
});
