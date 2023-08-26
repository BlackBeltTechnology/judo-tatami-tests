package hu.blackbelt.judo.tatami.itests.generator.engine;

import com.github.jknack.handlebars.Context;
import com.github.jknack.handlebars.ValueResolver;
import com.google.common.collect.ImmutableMap;
import org.slf4j.Logger;
import hu.blackbelt.epsilon.runtime.execution.impl.BufferedSlf4jLogger;
import hu.blackbelt.judo.generator.commons.*;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Actor;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.TestModels;
import lombok.extern.slf4j.Slf4j;
import org.springframework.expression.spel.support.StandardEvaluationContext;

import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.*;
import java.util.stream.Collectors;

import static hu.blackbelt.judo.generator.commons.ModelGenerator.*;

/**
 * This class loads descriptor yaml file and processing it.
 * The yaml file contains an entries describes the generation itself. On entry can
 * be used to generate several entries of files. @see {@link hu.blackbelt.judo.generator.commons.GeneratorTemplate}
 */
@Slf4j
public class TatamiTestModelGenerator {

    public static final String NAME = "name";
    public static final Boolean TEMPLATE_DEBUG = System.getProperty("templateDebug") != null;
    public static final String ADD_DEBUG_TO_TEMPLATE = "addDebugToTemplate";
    public static final String TEMPLATE = "template";

    public static final String SELF = "self";
    public static final String ACTORS = "actors";
    public static final String ACTOR = "actor";
    public static final String MODEL = "model";


    public static GeneratorParameter<Actor> mapTestModelParameters(TatamiTestsModelGeneratorParameter parameter) {
        return GeneratorParameter.<Actor>generatorParameter()
                .generatorContext(parameter.generatorContext)
                .discriminatorPredicate(parameter.actorTypePredicate)
                .extraContextVariables(parameter.extraContextVariables)
                .targetDirectoryResolver(parameter.targetDirectoryResolver)
                .discriminatorTargetDirectoryResolver(parameter.actorTypeTargetDirectoryResolver)
                .discriminatorTargetNameResolver(a -> a.getName().replaceAll("[^\\.A-Za-z0-9_]", "_").toLowerCase())
                .log(parameter.log)
                .performExecutor(p -> execute(parameter))
                .validateChecksum(parameter.validateChecksum)
                .build();
    }

    public static GeneratorResult<Actor> execute(TatamiTestsModelGeneratorParameter.TatamiTestsModelGeneratorParameterBuilder builder) throws RuntimeException {
        return execute(builder.build());
    }
    public static GeneratorResult<Actor> execute(TatamiTestsModelGeneratorParameter parameter) throws RuntimeException {
        final AtomicBoolean loggerToBeClosed = new AtomicBoolean(false);
        Logger log = Objects.requireNonNullElseGet(parameter.log,
                () -> {
                    loggerToBeClosed.set(true);
                    return new BufferedSlf4jLogger(TatamiTestModelGenerator.log);
                });
        try {
            return execute(parameter.testModels, mapTestModelParameters(parameter), log);
        } catch (ExecutionException | InterruptedException e) {
            throw new RuntimeException(e);
        } finally {
            if (loggerToBeClosed.get()) {
                try {
                    if (log instanceof Closeable) {
                        ((Closeable) log).close();
                    }
                } catch (Exception e) {
                    //noinspection ThrowFromFinallyBlock
                    throw new RuntimeException(e);
                }
            }
        }
    }

    private static GeneratorResult<Actor> execute(TestModels testModels, GeneratorParameter<Actor> parameter, Logger log) throws InterruptedException, ExecutionException {
        GeneratorResult<Actor> result = GeneratorResult.<Actor>generatorResult().build();

        Set<Actor> actors = testModels.getModels().stream().flatMap(m -> m.getActors().stream())
                .filter(parameter.getDiscriminatorPredicate()).collect(Collectors.toSet());

        List<CompletableFuture<GeneratedFile>> tasks = new ArrayList<>();

        // Handlebars context builder
        for (GeneratorTemplate generatorTemplate : parameter.getGeneratorContext().getGeneratorModel().getTemplates()) {
            // It creates parameters accessible within templates.
            // It returns the function, the context creation itself is called when template is processed.
            Function<Object, Context.Builder> defaultHandlebarsContextBuilder = o -> {
                ImmutableMap.Builder<String, Object> params = ImmutableMap.<String, Object>builder()
                        .put(ADD_DEBUG_TO_TEMPLATE, TEMPLATE_DEBUG)
                        .put(ACTORS, actors)
                        .put(TEMPLATE, generatorTemplate)
                        .put(SELF, o)
                        .put(MODEL, testModels);

                Map<String, ?> extraVariables = parameter.getExtraContextVariables().get();
                extraVariables.forEach((k, v) -> {
                    if (k != null && v != null) {
                        params.put(k, v);
                    }
                });

                Context.Builder contextBuilder = Context.newBuilder(params.build());
                if (parameter.getGeneratorContext().getValueResolvers().size() > 0) {
                    contextBuilder.push(parameter.getGeneratorContext().getValueResolvers().toArray(ValueResolver[]::new));
                }
                return contextBuilder;
            };

            // SpringEL Context builder
            Function<Object, StandardEvaluationContext> defaultSpringELContextProvider = o -> {
                StandardEvaluationContext templateContext = parameter.getGeneratorContext().createSpringEvaluationContext();
                templateContext.setVariable(ADD_DEBUG_TO_TEMPLATE, TEMPLATE_DEBUG);
                templateContext.setVariable(ACTORS, actors);
                templateContext.setVariable(TEMPLATE, generatorTemplate);
                templateContext.setVariable(SELF, o);
                templateContext.setVariable(MODEL, testModels);

                Map<String, ?> extraVariables = parameter.getExtraContextVariables().get();
                extraVariables.forEach(templateContext::setVariable);
                return templateContext;
            };

            StandardEvaluationContext evaulationContext = defaultSpringELContextProvider.apply(testModels);
            final TemplateEvaulator templateEvaulator;
            try {
                templateEvaulator = generatorTemplate.getTemplateEvalulator(
                        parameter.getGeneratorContext(), evaulationContext);
            } catch (IOException e) {
                throw new RuntimeException("Could not evaluate template", e);
            }

            if (generatorTemplate.isActorTypeBased()) {
                actors.forEach(actor -> {
                    evaulationContext.setVariable(ACTOR, actor);

                    Collection<?> processingList = new HashSet<>(Collections.singletonList(actor));
                    if (templateEvaulator.getFactoryExpression() != null) {
                        processingList = templateEvaulator.getFactoryExpressionResultOrValue(generatorTemplate, actor, Collection.class);
                    }
                    for (Object element : templateEvaulator.getFactoryExpressionResultOrValue(generatorTemplate, processingList, Collection.class)) {
                        tasks.add(CompletableFuture.supplyAsync(() -> {
                            StandardEvaluationContext templateContext = defaultSpringELContextProvider.apply(element);
                            templateContext.setVariable(ACTOR, actor);

                            Context.Builder contextBuilder = defaultHandlebarsContextBuilder.apply(element)
                                    .combine(ACTOR, actor);

                            callBindContextForTypeIfCan(parameter.getGeneratorContext(), StandardEvaluationContext.class, templateContext);
                            callBindContextForTypeIfCan(parameter.getGeneratorContext(), Map.class, parameter.getExtraContextVariables().get());

                            generatorTemplate.evalToContextBuilder(templateEvaulator, contextBuilder, templateContext);
                            GeneratedFile generatedFile = generateFile(parameter.getGeneratorContext(), templateContext, templateEvaulator, generatorTemplate, contextBuilder, log);
                            result.getGeneratedByDiscriminator().get(actor).add(generatedFile);
                            return generatedFile;
                        }));
                    }
                });
            } else {
                evaulationContext.setVariable(TEMPLATE, generatorTemplate);
                Set<?> iterableCollection = new HashSet<>(List.of(generatorTemplate));

                if (templateEvaulator.getTemplate() != null) {
                    iterableCollection = new HashSet<>(Collections.singletonList(testModels));
                }

                for (Object element : templateEvaulator.getFactoryExpressionResultOrValue(generatorTemplate, iterableCollection, Collection.class)) {
                    tasks.add(CompletableFuture.supplyAsync(() -> {

                        StandardEvaluationContext templateContext = defaultSpringELContextProvider.apply(element);
                        Context.Builder contextBuilder = defaultHandlebarsContextBuilder.apply(element);

                        callBindContextForTypeIfCan(parameter.getGeneratorContext(), StandardEvaluationContext.class, templateContext);
                        callBindContextForTypeIfCan(parameter.getGeneratorContext(), Map.class, parameter.getExtraContextVariables().get());

                        generatorTemplate.evalToContextBuilder(templateEvaulator, contextBuilder, evaulationContext);
                        GeneratedFile generatedFile = generateFile(parameter.getGeneratorContext(), templateContext, templateEvaulator, generatorTemplate, contextBuilder, log);
                        result.getGenerated().add(generatedFile);
                        return generatedFile;
                    }));
                }
            }
        }

        StreamHelper.performFutures(tasks);
        return result;
    }

    public static void generateToDirectory(TatamiTestsModelGeneratorParameter.TatamiTestsModelGeneratorParameterBuilder builder) throws Exception {
        generateToDirectory(builder.build());
    }

    public static void generateToDirectory(TatamiTestsModelGeneratorParameter parameter) throws Exception {
        ModelGenerator.generateToDirectory(mapTestModelParameters(parameter));
    }


    public static void recalculateChecksumForDirectory(TatamiTestsModelGeneratorParameter.TatamiTestsModelGeneratorParameterBuilder builder) throws Exception {
        recalculateChecksumForDirectory(builder.build());
    }

    public static void recalculateChecksumForDirectory(TatamiTestsModelGeneratorParameter parameter) throws Exception {

        GeneratorParameter<Actor> genericParams = mapTestModelParameters(parameter);

        Set<Actor> actors = parameter.testModels.getModels().stream().flatMap(m -> m.getActors().stream())
                .filter(genericParams.getDiscriminatorPredicate()).collect(Collectors.toSet());

        ModelGenerator.recalculateChecksumToDirectory(genericParams, actors);
    }
}
