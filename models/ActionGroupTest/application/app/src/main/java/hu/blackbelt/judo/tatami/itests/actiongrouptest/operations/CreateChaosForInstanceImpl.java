package hu.blackbelt.judo.tatami.itests.actiongrouptest.operations;

import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest._default_transferobjecttypes.planet.Planet;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammer;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammerException;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.entropy.Entropy;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.genesystype.GenesysType;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.magicwand.MagicWand;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.stackoverflowinbigbang.StackOverflowInBigBang;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.api.actiongrouptest.view.stackoverflowinbigbang.StackOverflowInBigBangException;
import hu.blackbelt.judo.tatami.itests.actiongrouptest.operation.actiongrouptest._default_transferobjecttypes.planet.CreateChaosForInstance;
import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;

import java.time.LocalDate;

@Component
@Slf4j
public class CreateChaosForInstanceImpl implements CreateChaosForInstance {

    public Entropy apply(Planet _this, MagicWand input) throws
            StackOverflowInBigBangException,
            DivisionByZeroByThorHammerException {

        log.info("Calling op");

        if (input.getPerform() == null) {
            return Entropy.builder()
                    .withOhh("Test")
                    .build();
        } else if (input.getPerform() == GenesysType.StackOverflowInBingBang) {
            StackOverflowInBigBang msg = StackOverflowInBigBang.builder()
                    .withGameOfLifeMessage("Test")
                    .withGodExists(false)
                    .withTheDateOfGenesis(LocalDate.now())
                    .build();

            throw new StackOverflowInBigBangException(msg);
        } else if (input.getPerform() == GenesysType.DivisionByZeroByThorHammer) {
            DivisionByZeroByThorHammer msg = DivisionByZeroByThorHammer.builder()
                    .withKickBack("Test")
                    .build();

            throw new DivisionByZeroByThorHammerException(msg);
        }
        return null;
    }

}
