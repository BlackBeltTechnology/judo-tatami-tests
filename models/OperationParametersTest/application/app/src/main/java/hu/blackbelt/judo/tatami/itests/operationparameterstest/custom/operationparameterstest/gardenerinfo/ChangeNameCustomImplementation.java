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

package hu.blackbelt.judo.tatami.itests.operationparameterstest.custom.operationparameterstest.gardenerinfo;

import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfo;
import hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfoDao;
import org.osgi.service.component.annotations.Reference;

/**
 * 
 * 
 * //this.name = this.name + 'changed';
 * 
 * Usage:
 *  1. Rename this file from ChangeNameCustomImplementation.java.default to ChangeNameCustomImplementation.java
 *  2. Implement method
 *  3. To ignore the generation of ChangeNameCustomImplementation.java.default file, put it to .generator-ignore file
 *  4. To inject dao, import @org.osgi.service.component.annotations.* package and use @Reference annotation
 */
@org.osgi.service.component.annotations.Component(immediate = true, service = hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.ChangeName.class)
public class ChangeNameCustomImplementation implements hu.blackbelt.judo.tatami.itests.operationparameterstest.operation.operationparameterstest.gardenerinfo.ChangeName {

    @Reference
    GardenerInfoDao gardenerInfoDao;

    @Override
    public void accept(hu.blackbelt.judo.tatami.itests.operationparameterstest.api.operationparameterstest.gardenerinfo.GardenerInfo _this)  {
        if(_this.getName() != null && _this.getName().isPresent()) {
            _this.setName(_this.getName().get() + "_Changed");
            gardenerInfoDao.update(_this);
        }
    }

}
