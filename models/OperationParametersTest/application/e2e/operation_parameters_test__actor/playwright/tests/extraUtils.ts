import { type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { testIds } from '../helpers/TestIdHelper';
import {
  FlowerInfoForm,
  GardenInfoForm,
  GardenInfoTable,
  NavigationItems
} from '../helpers/visualElementIds/VisualElementIds';

const form = new FormHelper();
const tabBar = GardenInfoForm.form.tabBar;
const attributes = tabBar.group_2;

/**
 * Creates a garden with its eager flowers through the modeled create flow.
 *
 * The garden is committed by the form's own `CreateActionDefinition` button.
 * The RELATIONS group also carries a `submit` control, but that one is a
 * `CustomActionDefinition`: it does not commit the form and leaves the dialog
 * open, so it is never the create gesture.
 */
export async function createGarden(apiHelper: ApiHelper, page: Page, id: string, address: string, flowers: Flower[]) {
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.navigation(NavigationItems.gardens.id)),
        /.*~list$/
    );
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.button(GardenInfoTable.table.table.toolbarActions.create)),
        /.*template$/
    );

    for (const flower of flowers) {
        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(testIds.button(tabBar.rELATIONS.flowers.toolbarActions.create)),
            /.*template$/
        );
        await form.selectEnum(page, FlowerInfoForm.form.type.id, flower.type);
        await form.setValue(page, FlowerInfoForm.form.colour.id, flower.colour);
        // An eager relation item is staged locally until the parent persists, so
        // this create emits no request at all. The completed gesture is the
        // dialog closing, not a response.
        const flowerType = page.getByTestId(testIds.field(FlowerInfoForm.form.type.id));
        await page.getByTestId(testIds.button(FlowerInfoForm.actions.create)).click();
        await flowerType.waitFor({ state: 'hidden' });
    }

    await page.getByTestId(testIds.tab(tabBar._id, attributes._id, 1)).click();
    await form.setValue(page, attributes.address.id, address);
    await form.setValue(page, attributes.id.id, id);
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.button(GardenInfoForm.actions.create)),
        /.*list$/
    );
}

export interface Flower {
    type: 'Rose' | 'Orchid' | 'Tulip';
    colour: string;
}
