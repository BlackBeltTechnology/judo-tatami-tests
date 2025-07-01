/// ///////////////////////////////////////////////////////////////////////////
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

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.decoration.DecorationDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.decoration.DecorationForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.equipment.Equipment;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.florist.FloristDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.florist.FloristForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.Flower;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.garden.Garden;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.garden.GardenDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.garden.GardenForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.GardenerDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.GardenerForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gnome.GnomeForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.Lawn;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.gardentype.GardenType;
import org.osgi.service.component.annotations.Reference;

import java.util.List;
import java.util.UUID;

/**
 *
 *
 * new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Calendula)
 * new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Tulip)
 * new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Tulip)
 * new OperationParametersTest::Flower(colour = "yellow", type = OperationParametersTest::types::FlowerType#Dandelion)
 * new OperationParametersTest::Flower(colour = "red", type = OperationParametersTest::types::FlowerType#Tulip)
 * new OperationParametersTest::Decoration(name = "ribbon")
 * new OperationParametersTest::Decoration(name = "silk")
 * new OperationParametersTest::Decoration(name = "wrapper")
 *
 * var OperationParametersTest::FlowerGarden garden = new OperationParametersTest::FlowerGarden(id = 'StaticId1')
 * garden.address = "2 Ribbon Street, Rainbow City"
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
 * var OperationParametersTest::Lawn lawn = new OperationParametersTest::Lawn(id = 1, address = "9 Ribbon Road, Orchid Town")
 * garden.lawn = lawn
 *
 * garden.equipment += new OperationParametersTest::Equipment(id = 'StaticEquipment1', name = "shovel")
 *
 * garden.gnome = new OperationParametersTest::Gnome(hatColour = "red")
 *
 * new OperationParametersTest::Florist("Jane")
 * new OperationParametersTest::Florist("Jessica")
 * new OperationParametersTest::Florist("Mary")
 * new OperationParametersTest::Florist("Tony")
 *
 * new OperationParametersTest::Gardener(name = "Tom")
 * new OperationParametersTest::Gardener(name = "John")
 * new OperationParametersTest::Gardener(name = "James")
 * new OperationParametersTest::Gardener(name = "Henry")
 *
 * Usage:
 *  1. Rename this file from InitCustomImplementation.java.default to InitCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of InitCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.Init.class)
public class InitCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.Init {

    @Reference
    FlowerDao flowerDao;

    @Reference
    DecorationDao decorationDao;

    @Reference
    GardenDao gardenDao;

    @Reference
    FloristDao floristDao;

    @Reference
    GardenerDao gardenerDao;

    @Override
    public void run() {
        flowerDao.create(FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Calendula).build());
        flowerDao.create(FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Tulip).build());
        flowerDao.create(FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Tulip).build());
        flowerDao.create(FlowerForCreate.builder().withColour("red").withType(FlowerType.Dandelion).build());

        decorationDao.create(DecorationForCreate.builder().withName("ribbon").build());
        decorationDao.create(DecorationForCreate.builder().withName("silk").build());
        decorationDao.create(DecorationForCreate.builder().withName("wrapper").build());

        gardenDao.create(GardenForCreate
                .builder()
                .withId(UUID.randomUUID().toString())
                .withAddress("52 Silk Road, Rainbow City")
                .withPretty(true)
                .withType(GardenType.japanese)
                .withFlowers(
                        List.of(
                                FlowerForCreate.builder().withColour("orange").withType(FlowerType.Calendula).build(),
                                FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Tulip).build(),
                                FlowerForCreate.builder().withColour("pink").withType(FlowerType.Tulip).build(),
                                FlowerForCreate.builder().withColour("yellow").withType(FlowerType.Dandelion).build(),
                                FlowerForCreate.builder().withColour("red").withType(FlowerType.Tulip).build(),
                                FlowerForCreate.builder().withColour("blue").withType(FlowerType.Orchid).build(),
                                FlowerForCreate.builder().withColour("red").withType(FlowerType.Rose).build(),
                                FlowerForCreate.builder().withColour("white").withType(FlowerType.Daisy).build()
                        )
                )
                .withLawn(Lawn.builder().withAddress("9 Ribbon Road, Orchid Town").withId(UUID.randomUUID().toString()).build())
                .withEquipment(List.of(
                        Equipment.builder().withId(UUID.randomUUID().toString()).withName("shovel").build()
                ))
                .withGnome(GnomeForCreate.builder().withHatColour("red").build())
                .build()
        );

        floristDao.create(FloristForCreate.builder().withName("Jane").build());
        floristDao.create(FloristForCreate.builder().withName("Jessica").build());
        floristDao.create(FloristForCreate.builder().withName("Mary").build());
        floristDao.create(FloristForCreate.builder().withName("Tony").build());

        gardenerDao.create(GardenerForCreate.builder().withName("Tom").build());
        gardenerDao.create(GardenerForCreate.builder().withName("John").build());
        gardenerDao.create(GardenerForCreate.builder().withName("James").build());
        gardenerDao.create(GardenerForCreate.builder().withName("Henry").build());

        List<FlowerForCreate> flowers = List.of(
                FlowerForCreate.builder()
                                .withType(FlowerType.Rose)
                                .withColour("white")
                                .build(),
                FlowerForCreate.builder()
                        .withType(FlowerType.Tulip)
                        .withColour("red")
                        .build(),
                FlowerForCreate.builder()
                        .withType(FlowerType.Orchid)
                        .withColour("purple")
                        .build()
        );

        gardenDao.create(GardenForCreate.builder()
                .withId("9575a721-f323-4521-842e-12dcbace659d")
                .withAddress("667 Denesik Brooks, East Tatumton, Alaska")
                .withFlowers(flowers)
                .build());

    }

}
