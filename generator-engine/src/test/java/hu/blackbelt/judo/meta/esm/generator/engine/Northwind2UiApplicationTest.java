package hu.blackbelt.judo.meta.esm.generator.engine;

/*-
 * #%L
 * Judo :: ESM :: Model :: Genetator :: Engine
 * %%
 * Copyright (C) 2018 - 2023 BlackBelt Technology
 * %%
 * This program and the accompanying materials are made available under the
 * terms of the Eclipse Public License 2.0 which is available at
 * http://www.eclipse.org/legal/epl-2.0.
 *
 * This Source Code may also be made available under the following Secondary
 * Licenses when the conditions for such availability set forth in the Eclipse
 * Public License, v. 2.0 are satisfied: GNU General Public License, version 2
 * with the GNU Classpath Exception which is
 * available at https://www.gnu.org/software/classpath/license.html.
 *
 * SPDX-License-Identifier: EPL-2.0 OR GPL-2.0 WITH Classpath-exception-2.0
 * #L%
 */

import com.google.common.collect.ImmutableMap;
import hu.blackbelt.epsilon.runtime.execution.api.Log;
import hu.blackbelt.epsilon.runtime.execution.impl.BufferedSlf4jLogger;
import hu.blackbelt.judo.generator.commons.ModelGenerator;
import hu.blackbelt.judo.generator.commons.TemplateHelperFinder;
import hu.blackbelt.judo.meta.esm.accesspoint.ActorType;
import hu.blackbelt.judo.meta.esm.runtime.EsmModel;
import hu.blackbelt.model.northwind.esm.NorthwindEsmModel;
import lombok.extern.slf4j.Slf4j;
import org.eclipse.emf.common.util.URI;
import org.eclipse.emf.ecore.EObject;
import org.junit.jupiter.api.*;

import java.io.File;
import java.util.*;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;

import static hu.blackbelt.judo.meta.esm.runtime.EsmModel.SaveArguments.esmSaveArgumentsBuilder;
import static hu.blackbelt.judo.meta.esm.runtime.EsmModel.buildEsmModel;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.linesOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

@Slf4j
public class Northwind2UiApplicationTest {

    public static final String NORTHWIND_TEST = "northwind-test";

    public static final String BASE = "base";
    public static final String OVERRIDE = "override";

    private final String TEST_SOURCE_MODEL_NAME = "urn:test.judo-meta-esm";
    private final String TEST = "northwind";
    private final String TARGET_TEST_CLASSES = "target/test-classes";

    EsmModel esmModel;

    String testName;
    Map<EObject, List<EObject>> resolvedTrace;

    @BeforeEach
    void setUp() {
        esmModel = buildEsmModel().uri(URI.createURI(TEST_SOURCE_MODEL_NAME)).build();
    }

    @AfterEach
    void tearDown() throws Exception {
        esmModel.saveEsmModel(esmSaveArgumentsBuilder().file(new File(TARGET_TEST_CLASSES, testName + "-esm2ui.model")));
    }

    @Test
    void testCreateFlutterApplication() throws Exception {
        testName = "Northwind";

        esmModel = NorthwindEsmModel.fullDemo();
        File testOutput =  new File(TARGET_TEST_CLASSES, NORTHWIND_TEST);

        LinkedHashMap uris = new LinkedHashMap();
        uris.put(new File(TARGET_TEST_CLASSES, BASE).toString(), new File(TARGET_TEST_CLASSES, BASE).toURI());
        uris.put(new File(TARGET_TEST_CLASSES, OVERRIDE).toString(), new File(TARGET_TEST_CLASSES, OVERRIDE).toURI());

        try (Log bufferedLog = new BufferedSlf4jLogger(log)) {
            EsmGenerator.generateToDirectory(EsmGeneratorParameter.esmGeneratorParameter()
                    .esmModel(esmModel)
                    .generatorContext(ModelGenerator.createGeneratorContext(
                            ModelGenerator.CreateGeneratorContextArgument.builder()
                                    .descriptorName("test-project")
                                    .uris(uris)
                                    .helpers(TemplateHelperFinder.collectHelpersAsClass(this.getClass().getClassLoader()))
                                    .build()))
                    .log(bufferedLog)
                    .targetDirectoryResolver(() -> testOutput)
                    .actorTypeTargetDirectoryResolver( a -> testOutput)
                    .extraContextVariables(() -> ImmutableMap.of("extra", "extra"))
            );
        }

        final Optional<ActorType> application = allEsm(ActorType.class)
                .findAny();
        assertTrue(application.isPresent());

        assertTrue(new File(testOutput, "Admin").isDirectory());
        assertTrue(new File(testOutput, "AuthExternalUser").isDirectory());
        assertTrue(new File(testOutput, "AuthInternalUser").isDirectory());
        assertTrue(new File(testOutput, "ExternalUser").isDirectory());
        assertTrue(new File(testOutput, "InternalUser").isDirectory());

        assertThat(linesOf(new File(testOutput, "Admin/actorToOverride"))).containsExactly(
                "DECORATED Name: Admin",
                "Extra: extra",
                "FQName: northwind::Admin",
                "PlainName: admin",
                "Plain FQ: northwind__admin",
                "Path FQ: northwind__admin",
                "ModelName FQ: Northwind",
                "Package Name FQ: ",
                ""
        );

        assertThat(linesOf(new File(testOutput, "Admin/actorReplaced"))).containsExactly(
                "REPLACED",
                "Name: Admin",
                "FQName: northwind::Admin",
                "PlainName: admin",
                "Plain FQ: northwind__admin",
                "Path FQ: northwind__admin",
                "ModelName FQ: Northwind",
                "Package Name FQ: ",
                ""
        );

        assertThat(!new File(testOutput, "Admin/actorToReplace").exists());

        assertThat(!new File(testOutput, "Admin/actorToDelete").exists());

        assertThat(!new File(testOutput, "Admin/actorToNotGenerated").exists());

    }

    static <T> Stream<T> asStream(Iterator<T> sourceIterator, boolean parallel) {
        Iterable<T> iterable = () -> sourceIterator;
        return StreamSupport.stream(iterable.spliterator(), parallel);
    }

    <T> Stream<T> allEsm() {
        return asStream((Iterator<T>) esmModel.getResourceSet().getAllContents(), false);
    }

    private <T> Stream<T> allEsm(final Class<T> clazz) {
        return allEsm().filter(e -> clazz.isAssignableFrom(e.getClass())).map(e -> (T) e);
    }

}
