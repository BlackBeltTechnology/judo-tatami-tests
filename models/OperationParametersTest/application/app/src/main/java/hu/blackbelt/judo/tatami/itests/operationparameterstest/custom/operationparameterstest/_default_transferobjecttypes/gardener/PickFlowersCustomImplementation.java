//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #allCustomizableOperations(#model)
// Path expression: '/'+#emptyCustomOperationOsgiParentPath(#self)+'/'+#emptyCustomOperationOsgiName(#self)+'.java.default'
// Template name: empty-custom-operation-implementation-osgi.java
// Template file: osgi/empty-custom-operation-implementation-osgi.java.hbs
// Debug: false
// Payload validator: false
// Optional types: false

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest._default_transferobjecttypes.gardener;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.Bouquet;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.BouquetDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.BouquetForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.Flower;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.garden.Garden;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoDao;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * /// create bouquet
 * var OperationParametersTest::Bouquet b = new OperationParametersTest::Bouquet(pretty = true);
 * 
 * for (flower in input.flowers) {
 * 	b.flowers += new OperationParametersTest::Flower(colour = flower.colour, type = flower.type)
 * }
 * 
 * b.origin += mutable input;
 * 
 * return b;
 * 
 * Usage:
 *  1. Rename this file from PickFlowersCustomImplementation.java.default to PickFlowersCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of PickFlowersCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.PickFlowers.class)
public class PickFlowersCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.PickFlowers {

    @Reference
    BouquetDao bouquetDao;

    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.Bouquet apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.Gardener _this, hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo input)  {
        Bouquet bouquet = bouquetDao.create(BouquetForCreate.builder().withPretty(true).build());

        for (FlowerInfo flower : input.getFlowers()) {
            bouquetDao.createFlowers(bouquet, FlowerForCreate.builder().withColour(flower.getColour().orElse(null)).withType(flower.getType().orElse(null)).build());
        }
        bouquetDao.addOrigin(bouquet, input.adaptTo(Garden.class));
        bouquet = bouquetDao.getById(bouquet.identifier()).orElseThrow();

        return bouquet;
    }

}
