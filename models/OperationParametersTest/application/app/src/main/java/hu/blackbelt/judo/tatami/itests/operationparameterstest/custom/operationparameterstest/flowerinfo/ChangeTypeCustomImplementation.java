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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest.flowerinfo;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfoDao;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * // SDK
 * 
 * Usage:
 *  1. Rename this file from ChangeTypeCustomImplementation.java.default to ChangeTypeCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of ChangeTypeCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.flowerinfo.ChangeType.class)
public class ChangeTypeCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.flowerinfo.ChangeType {
    @Reference
    FlowerInfoDao flowerInfoDao;

    @Override
    public void accept(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo _this, hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.flowerinfo.FlowerInfo input)  {
        _this.setType(input.getType().orElse(null));
        flowerInfoDao.update(_this);
    }

}
