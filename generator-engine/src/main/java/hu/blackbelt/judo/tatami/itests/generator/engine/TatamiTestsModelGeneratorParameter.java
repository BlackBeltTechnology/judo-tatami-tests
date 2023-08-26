package hu.blackbelt.judo.tatami.itests.generator.engine;

import com.google.common.collect.ImmutableMap;
import org.slf4j.Logger;
import hu.blackbelt.judo.generator.commons.ModelGeneratorContext;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Actor;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.TestModels;
import lombok.Builder;
import lombok.NonNull;

import java.io.File;
import java.util.Map;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

@Builder(builderMethodName = "tatamiTestsGeneratorParameter")
public final class TatamiTestsModelGeneratorParameter {
    @NonNull
    TestModels testModels;

    @Builder.Default
    ModelGeneratorContext generatorContext = null;

    @Builder.Default
    Predicate<Actor> actorTypePredicate = a -> true;

    @NonNull
    Function<Actor, File> actorTypeTargetDirectoryResolver;

    @NonNull
    Supplier<File> targetDirectoryResolver;

    Logger log;

    @Builder.Default
    Supplier<Map<String, ?>> extraContextVariables = () -> ImmutableMap.of();

    @Builder.Default
    boolean validateChecksum = false;
}
