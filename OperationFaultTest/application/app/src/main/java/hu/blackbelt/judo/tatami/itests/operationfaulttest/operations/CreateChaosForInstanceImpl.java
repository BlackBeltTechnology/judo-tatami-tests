package hu.blackbelt.judo.tatami.itests.operationfaulttest.operations;

import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest._default_transferobjecttypes.chaos.Chaos;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammer;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.divisionbyzerobythorhammer.DivisionByZeroByThorHammerException;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.entropy.Entropy;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.genesystype.GenesysType;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.magicwand.MagicWand;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.stackoverflowinbigbang.StackOverflowInBigBang;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.api.operationfaulttest.view.stackoverflowinbigbang.StackOverflowInBigBangException;
import hu.blackbelt.judo.tatami.itests.operationfaulttest.operation.operationfaulttest._default_transferobjecttypes.chaos.CreateChaosForInstance;
import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;

import java.time.LocalDate;

@Component
@Slf4j
public class CreateChaosForInstanceImpl implements CreateChaosForInstance {

    public Entropy apply(Chaos _this, MagicWand input) throws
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
