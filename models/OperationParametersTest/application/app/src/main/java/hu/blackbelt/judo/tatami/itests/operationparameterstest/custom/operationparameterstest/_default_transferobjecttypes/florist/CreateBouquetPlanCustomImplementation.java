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

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.Flower;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.flower.FlowerForCreate;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.bouquetplan.BouquetPlan;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.bouquetplan.BouquetPlanDao;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.types.flowertype.FlowerType;
import org.osgi.service.component.annotations.Reference;

import java.util.Map;
import java.util.stream.Collectors;

/**
 *
 *
 * var OperationParametersTest::BouquetPlan bouquet = new OperationParametersTest::BouquetPlan()
 * bouquet.wrapperColour = "silver"
 * bouquet.flowers += OperationParametersTest::Flower!filter(f | f.type == OperationParametersTest::types::FlowerType#Calendula)!any()
 * bouquet.flowers += OperationParametersTest::Flower!filter(f | f.type == OperationParametersTest::types::FlowerType#Dandelion)!any()
 * bouquet.flowers += OperationParametersTest::Flower!filter(f | f.type == OperationParametersTest::types::FlowerType#Tulip)!any()
 *
 * return bouquet
 *
 * Usage:
 *  1. Rename this file from CreateBouquetPlanCustomImplementation.java.default to CreateBouquetPlanCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of CreateBouquetPlanCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.CreateBouquetPlan.class)
public class CreateBouquetPlanCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest._default_transferobjecttypes.florist.CreateBouquetPlan {

    @Reference
    FlowerDao flowerDao;

    @Reference
    BouquetPlanDao bouquetPlanDao;


    @Override
    public hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.bouquetplan.BouquetPlan apply(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest._default_transferobjecttypes.florist.Florist _this) {

        Flower calendula = flowerDao.create(FlowerForCreate.builder().withType(FlowerType.Calendula).build());
        Flower dandelion = flowerDao.create(FlowerForCreate.builder().withType(FlowerType.Dandelion).build());
        Flower tulip = flowerDao.create(FlowerForCreate.builder().withType(FlowerType.Tulip).build());

        BouquetPlan bouquetPlan = BouquetPlan.builder().withWrapperColour("silver").addToFlowers(calendula.adaptTo(FlowerInfo.class), dandelion.adaptTo(FlowerInfo.class), tulip.adaptTo(FlowerInfo.class)).build();

        // add derived elements
        Map<String, Object> map = bouquetPlan.toMap();
        map.put("roses", bouquetPlanDao.queryRoses().selectList().stream().map(FlowerInfo::toMap).toList());

        return BouquetPlan.from(map);
    }




}
