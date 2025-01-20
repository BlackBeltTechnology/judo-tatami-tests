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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest._default_transferobjecttypes.gardener;

/**
 *
 *
 * /* 
 * var OperationParametersTest::types::Integer number = OperationParametersTest::Garden!max(g | g.id)
 * var OperationParametersTest::GardenInfo garden = new OperationParametersTest::GardenInfo(id = number + 1)
 *
 * if (input.address!isUndefined()){
 * 	garden.address = "11 Silver Square, Orchid Town"
 * } else {
 * 	garden.address = input.address
 * }
 *
 * if (input.lastMowingDate!isUndefined()){
 * 	garden.lastMowingDate = `2021-03-01`
 * } else {
 * 	garden.lastMowingDate = input.lastMowingDate
 * }
 *
 * garden.pretty = input.pretty
 *
 * if (input.type!isUndefined()){
 * 	garden.type = OperationParametersTest::types::GardenType#japanese
 * } else {
 * 	garden.type = input.type
 * }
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
 * var OperationParametersTest::Lawn lawn = new OperationParametersTest::Lawn(id = OperationParametersTest::Lawn!max(g | g.id) + 1, address = garden.address + "_Lawn")
 * garden.lawn = lawn
 *
 * garden.equipment += new OperationParametersTest::Equipment(idNumber = OperationParametersTest::Equipment!max(g | g.idNumber) + 1, name = "shovel")
 *
 * garden.gnome = new OperationParametersTest::Gnome(hatColour = "blue")
 *
 * */

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.equipment.Equipment;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.Lawn;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoForCreateBuilder;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gnomeinfo.GnomeInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.lawninfo.LawnInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.gardentype.GardenType;
import org.osgi.service.component.annotations.Reference;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

/*
 * Usage:
 *  1. Rename this file from CreateGardenCustomImplementation.java.default to CreateGardenCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateGardenCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.CreateGarden.class)
public class CreateGardenCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.CreateGarden {

    @Reference
    GardenInfoDao gardenInfoDao;

    @Reference
    LawnDao lawnDao;

    @Override
    public void accept(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.Gardener _this, hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenplan.GardenPlan input) {
        GardenInfoForCreate gardenInfoForCreate = GardenInfoForCreate.builder().withId(UUID.randomUUID().toString()).build();

        String addressName = "11 Silver Square, Orchid Town";
        if (input.getAddress() != null && input.getAddress().isPresent()) {
            addressName = input.getAddress().get();
        }
        gardenInfoForCreate.setAddress(addressName);
        gardenInfoForCreate.setLastMowingDate(LocalDate.of(2021, 3, 1));
        if (input.getLastMowingDate() != null && input.getLastMowingDate().isPresent()) {
            gardenInfoForCreate.setLastMowingDate(input.getLastMowingDate().get());
        }
        if (input.getPretty() != null && input.getPretty().isPresent()) {
            gardenInfoForCreate.setPretty(input.getPretty().get());
        }
        gardenInfoForCreate.setType(GardenType.japanese);
        if (input.getType() != null && input.getType().isPresent()) {
            gardenInfoForCreate.setType(input.getType().get());
        }
        gardenInfoForCreate.setFlowers(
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
                );

        Lawn lawn = lawnDao.create(LawnForCreate.builder().withAddress(addressName + "_Lawn").withId(UUID.randomUUID().toString()).build());
        gardenInfoForCreate.setLawn(lawn.adaptTo(LawnInfoForCreate.class));
        gardenInfoForCreate.setEquipment(List.of(Equipment.builder().withId(UUID.randomUUID().toString()).withName("shovel").build()));
        gardenInfoForCreate.setGnome(GnomeInfoForCreate.builder().withHatColour("blue").build());

        GardenInfo gardenInfo = gardenInfoDao.create(gardenInfoForCreate);

    }

}
