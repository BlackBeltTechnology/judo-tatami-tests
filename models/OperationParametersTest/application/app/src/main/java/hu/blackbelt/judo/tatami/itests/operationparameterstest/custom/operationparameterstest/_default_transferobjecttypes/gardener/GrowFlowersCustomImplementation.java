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

/**
 * 
 * 
 * /* 
 * var OperationParametersTest::GardenInfo garden = OperationParametersTest::GardenInfo!filter(g | g.id == input.id)!any()
 * 
 * if (garden!isUndefined()) {
 * 	var OperationParametersTest::types::Integer number = OperationParametersTest::GardenInfo!max(g | g.id)
 * 	garden = new OperationParametersTest::GardenInfo(id = number + 1)
 * }
 * 
 * /*for (f in input.flowers) {
 * 	garden.flowers += new OperationParametersTest::Flower(colour = f.colour, type = f.type)
 * }
 * 
 * if (input.welcomeFlower!isDefined()) {
 * 	garden.flowers += new OperationParametersTest::Flower(colour = input.welcomeFlower.colour, type = input.welcomeFlower.type)
 * }
 * 
 * for (f in input.delicateFlowers) {
 * 	garden.flowers += new OperationParametersTest::Flower(colour = f.colour, type = f.type)
 * }\*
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
 * if (input.lawn!isDefined()) {
 * 	var OperationParametersTest::types::Integer number = OperationParametersTest::Lawn!max(g | g.id)
 * 	unset garden.lawn
 * 	garden.lawn = new OperationParametersTest::Lawn(id = number + 1, address = input.lawn.address)
 * }
 * 
 * if (not input.workingEquipment!empty()) {
 * 	for (e in input.workingEquipment) {
 * 		var OperationParametersTest::types::Integer number = OperationParametersTest::Equipment!max(g | g.idNumber)
 * 		garden.workingEquipment += new OperationParametersTest::Equipment(idNumber = number + 1, name = "scissors", damaged = false)
 * 	}
 * }
 * 
 * */

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.equipment.Equipment;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.equipment.EquipmentForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.Lawn;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.lawn.LawnForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.lawninfo.LawnInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.lawninfo.LawnInfoDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.lawninfo.LawnInfoForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import org.osgi.service.component.annotations.Reference;

import java.util.List;
import java.util.UUID;

/*
    if (input.gnome!isDefined()) {

 * 	garden.gnome = new OperationParametersTest::Gnome(hatColour = input.gnome.hatColour)
 * }
 * 
 * if (input.extraGnome!isDefined()) {
 * 	garden.extraGnome = new OperationParametersTest::Gnome(hatColour = input.extraGnome.hatColour)
 * }
 * 
 * 
 * Usage:
 *  1. Rename this file from GrowFlowersCustomImplementation.java.default to GrowFlowersCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of GrowFlowersCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.GrowFlowers.class)
public class GrowFlowersCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.gardener.GrowFlowers {

    @Reference
    GardenInfoDao gardenInfoDao;

    @Reference
    LawnDao lawnDao;


    @Override
    public void accept(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.gardener.Gardener _this, hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardeninfo.GardenInfo input)  {

        GardenInfo gardenInfo = input;

        if (input.getId() == null || input.getId().isEmpty()) {
            // new Garden
            gardenInfo = gardenInfoDao.create(GardenInfoForCreate.builder().withId(UUID.randomUUID().toString()).build());
        }

        gardenInfo.addToFlowers(
                        FlowerInfo.builder().withColour("orange").withType(FlowerType.Calendula).build(),
                        FlowerInfo.builder().withColour("yellow").withType(FlowerType.Tulip).build(),
                        FlowerInfo.builder().withColour("pink").withType(FlowerType.Tulip).build(),
                        FlowerInfo.builder().withColour("yellow").withType(FlowerType.Dandelion).build(),
                        FlowerInfo.builder().withColour("red").withType(FlowerType.Tulip).build(),
                        FlowerInfo.builder().withColour("blue").withType(FlowerType.Orchid).build(),
                        FlowerInfo.builder().withColour("red").withType(FlowerType.Rose).build(),
                        FlowerInfo.builder().withColour("white").withType(FlowerType.Daisy).build()
        );
        gardenInfo = gardenInfoDao.update(gardenInfo);

        if(input.getLawn() != null && input.getLawn().isPresent()) {
            Lawn lawnInfo = lawnDao.create(LawnForCreate.builder().withId(UUID.randomUUID().toString()).withAddress(input.getAddress().get()).build());
            gardenInfoDao.setLawn(gardenInfo, lawnInfo.adaptTo(LawnInfo.class));
        }

        if(!input.getWorkingEquipment().isEmpty()) {
            for (Equipment e : input.getWorkingEquipment()) {
                gardenInfoDao.createWorkingEquipment(gardenInfo, EquipmentForCreate.builder().withId(UUID.randomUUID().toString()).withName("scissors").withDamaged(false).build());
            }
        }
    }

}
