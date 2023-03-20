import { useMemo } from 'react';
import type { BundleContext } from '@pandino/pandino-api';
import {
  ComponentActorCreateYayy,
  COMPONENT_ACTOR_CREATE_YAYY,
} from '../pages/component_actor/stuffz/table/actions/PageCreateStuffzForm';
import { ApplicationCustomizer } from './interfaces';
import { CUSTOM_VISUAL_ELEMENT_INTERFACE_KEY } from './custom-element-types';

export class DefaultApplicationCustomizer implements ApplicationCustomizer {
  async customize(context: BundleContext): Promise<void> {
    context.registerService(CUSTOM_VISUAL_ELEMENT_INTERFACE_KEY, CustomTextInputForYayy, {
      component: COMPONENT_ACTOR_CREATE_YAYY,
    });
  }
}

const CustomTextInputForYayy: ComponentActorCreateYayy = ({ data, storeDiff, validation }) => {
  const yayy = useMemo<string | undefined | null>(() => data.yayy, [data.yayy]);
  const validationError = useMemo<string | undefined | null>(() => validation.get('yayy'), [validation]);

  return (
    <div>
      <label htmlFor="custom-yayy">Our own Yayy:</label>
      <input
        type="text"
        id="custom-yayy"
        maxLength={12}
        value={yayy as string}
        onChange={(event) => storeDiff('yayy', event.target.value)}
      />
      {validationError && <strong style={{ color: 'red' }}>{validationError}</strong>}
    </div>
  );
};
