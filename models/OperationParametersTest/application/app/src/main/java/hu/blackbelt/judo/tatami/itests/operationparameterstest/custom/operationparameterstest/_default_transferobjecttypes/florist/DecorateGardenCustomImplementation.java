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

/**
 * 
 * 
 * /* 
 * var OperationParametersTest::types::Integer number = OperationParametersTest::Garden!max(g | g.id)
 * var OperationParametersTest::FlowerGarden garden = new OperationParametersTest::FlowerGarden(id = number + 1)
 * garden.address = "52 Silk Road, Rainbow City"
 * garden.pretty = true
 * garden.type = OperationParametersTest::types::GardenType#japanese
 * 
 * garden.flowers += new OperationParametersTest::Flower(colour = "orange", type = OperationParametersTest::types::FlowerType#Calendula)
 * garden.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Tulip)
 * garden.flowers += new OperationParametersTest::Flower(colour = "pink", type = OperationParametersTest::types::FlowerType#Tulip)
 * garden.flowers += new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Dandelion)
 * garden.flowers += new OperationParametersTest::Flower(colour = "red", type = OperationParametersTest::types::FlowerType#Tulip)
 * garden.flowers += new OperationParametersTest::Flower(colour = "blue", type = OperationParametersTest::types::FlowerType#Orchid)
 * garden.flowers += new OperationParametersTest::Flower(colour = "red", type = OperationParametersTest::types::FlowerType#Rose)
 * garden.flowers += new OperationParametersTest::Flower(colour = "white", type = OperationParametersTest::types::FlowerType#Daisy)
 * 
 * var OperationParametersTest::types::Integer number2 = OperationParametersTest::Lawn!max(g | g.id)
 * var OperationParametersTest::Lawn lawn = new OperationParametersTest::Lawn(id = number2 + 1, address = "11 Silver Square, Orchid Town")
 * garden.lawn = lawn
 * 
 * var OperationParametersTest::types::Integer number3 = OperationParametersTest::Equipment!max(g | g.idNumber)
 * garden.equipment += new OperationParametersTest::Equipment(idNumber = number3 + 1, name = "shovel")
 * 
 * garden.gnome = new OperationParametersTest::Gnome(hatColour = "red")
 * 
 * return garden
 * 
 * */

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.bouquet.BouquetDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.equipment.EquipmentForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gnome.GnomeForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowergarden.FlowerGarden;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowergarden.FlowerGardenDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowergarden.FlowerGardenForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.gardentype.GardenType;
import org.osgi.service.component.annotations.Reference;

import java.util.List;
import java.util.UUID;

/*
 * Usage:
 *  1. Rename this file from DecorateGardenCustomImplementation.java.default to DecorateGardenCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of DecorateGardenCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.DecorateGarden.class)
public class DecorateGardenCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.DecorateGarden {

    @Reference
    BouquetDao bouquetDao;

    @Reference
    FlowerGardenDao flowerGardenDao;

    @Reference
    FlowerDao flowerDao;


    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowergarden.FlowerGarden apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.florist.Florist _this)  {

        return flowerGardenDao.create(FlowerGardenForCreate
                .builder()
                .withId(UUID.randomUUID().toString())
                .withAddress("52 Silk Road, Rainbow City")
                .withPretty(true)
                .withType(GardenType.japanese)
                .withFlowers(
                        List.of(
                                FlowerInfoForCreate.builder().withColour("orange").withType(FlowerType.Calendula).build(),
                                FlowerInfoForCreate.builder().withColour("yellow").withType(FlowerType.Tulip).build(),
                                FlowerInfoForCreate.builder().withColour("pink").withType(FlowerType.Tulip).build(),
                                FlowerInfoForCreate.builder().withColour("yellow").withType(FlowerType.Dandelion).build(),
                                FlowerInfoForCreate.builder().withColour("red").withType(FlowerType.Tulip).build(),
                                FlowerInfoForCreate.builder().withColour("blue").withType(FlowerType.Orchid).build(),
                                FlowerInfoForCreate.builder().withColour("red").withType(FlowerType.Rose).build(),
                                FlowerInfoForCreate.builder().withColour("white").withType(FlowerType.Daisy).build()
                        )
                )
                .withLawn(LawnForCreate.builder().withAddress("11 Silver Square, Orchid Town").withId(UUID.randomUUID().toString()).build())
                .withEquipment(List.of(
                        EquipmentForCreate.builder().withId(UUID.randomUUID().toString()).withName("shovel").build()
                ))
                .withGnome(GnomeForCreate.builder().withHatColour("red").build())
                .build()
        );
    }

}
