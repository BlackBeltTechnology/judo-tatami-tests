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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest._default_transferobjecttypes.florist;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.Bouquet;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.BouquetDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.BouquetForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.decoration.DecorationForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.Flower;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.garden.GardenDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * var OperationParametersTest::Bouquet bouquet = new OperationParametersTest::Bouquet()
 * bouquet.pretty = true
 * bouquet.decoration = new OperationParametersTest::Decoration(name = "ribbon")
 * 
 * var OperationParametersTest::Garden origin = OperationParametersTest::Garden!any()
 * bouquet.origin += origin
 * 
 * bouquet.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Calendula)
 * bouquet.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Tulip)
 * bouquet.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Tulip)
 * bouquet.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Dandelion)
 * bouquet.flowers += new OperationParametersTest::Flower(colour = "red", type = OperationParametersTest::types::FlowerType#Tulip)
 * 
 * return bouquet
 * 
 * Usage:
 *  1. Rename this file from CreateBouquetCustomImplementation.java.default to CreateBouquetCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateBouquetCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.CreateBouquet.class)
public class CreateBouquetCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.CreateBouquet {

    @Reference
    BouquetDao bouquetDao;

    @Reference
    GardenDao gardenDao;

    @Reference
    FlowerDao flowerDao;

    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.Bouquet apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.florist.Florist _this)  {

        Bouquet bouquet = bouquetDao.create(BouquetForCreate
                .builder()
                .withPretty(true)
                .withDecoration(DecorationForCreate.builder().withName("ribbon").build())
                .build());

        // add some garden
        bouquetDao.addOrigin(bouquet, gardenDao.query().selectOne().orElseThrow());
        bouquet.addToFlowers(
                Flower.builder().withColour("yellow").withType(FlowerType.Calendula).build(),
                Flower.builder().withColour("yellow").withType(FlowerType.Tulip).build(),
                Flower.builder().withColour("yellow").withType(FlowerType.Dandelion).build(),
                Flower.builder().withColour("red").withType(FlowerType.Tulip).build()
        );
        bouquet = bouquetDao.update(bouquet);
        bouquetDao.createFlowers(bouquet, FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Tulip).build());
        bouquet = bouquetDao.getById(bouquet.identifier().getIdentifier()).orElseThrow();

        return bouquet;
    }

}
