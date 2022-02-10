package hu.blackbelt.judo.tatami.itests.operationfaulttest.operations;

import lombok.extern.slf4j.Slf4j;
import org.osgi.service.component.annotations.Component;

import java.time.LocalDate;

@Component
@Slf4j
public class CreateChaosForInstance implements operation.operationfaulttest.Chaos.CreateChaosForInstance {

    public sdk.operationfaulttest.view.Entropy apply(sdk.operationfaulttest._default_transferobjecttypes.Chaos _this, sdk.operationfaulttest.view.MagicWand input) throws
            sdk.operationfaulttest.view.StackOverflowInBigBang.Exception,
            sdk.operationfaulttest.view.DivisionByZeroByThorHammer.Exception {

        log.info("Calling op");

        if (input.getPerform() == null) {
            return sdk.operationfaulttest.view.Entropy.builder()
                    .withOhh("Test")
                    .build();
        } else if (input.getPerform() == sdk.operationfaulttest.view.GenesysType.StackOverflowInBingBang) {
            sdk.operationfaulttest.view.StackOverflowInBigBang msg = sdk.operationfaulttest.view.StackOverflowInBigBang.builder()
                    .withGameOfLifeMessage("Test")
                    .withGodExists(false)
                    .withTheDateOfGenesis(LocalDate.now())
                    .build();

            throw new sdk.operationfaulttest.view.StackOverflowInBigBang.Exception(msg);
        } else if (input.getPerform() == sdk.operationfaulttest.view.GenesysType.DivisionByZeroByThorHammer) {
            sdk.operationfaulttest.view.DivisionByZeroByThorHammer msg = sdk.operationfaulttest.view.DivisionByZeroByThorHammer.builder()
                    .withKickBack("Test")
                    .build();

            throw new sdk.operationfaulttest.view.DivisionByZeroByThorHammer.Exception(msg);
        }
        return null;
    }

}
