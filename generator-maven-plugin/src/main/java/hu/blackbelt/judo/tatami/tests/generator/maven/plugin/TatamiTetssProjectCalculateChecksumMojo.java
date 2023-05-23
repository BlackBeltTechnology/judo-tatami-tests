package hu.blackbelt.judo.meta.esm.generator.maven.plugin;

/*-
 * #%L
 * Judo :: PSM :: Model :: Generator :: Maven :: Plugin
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

import hu.blackbelt.judo.meta.esm.generator.engine.EsmGenerator;
import hu.blackbelt.judo.meta.esm.generator.engine.EsmGeneratorParameter;
import org.apache.maven.plugins.annotations.LifecyclePhase;
import org.apache.maven.plugins.annotations.Mojo;
import org.apache.maven.plugins.annotations.ResolutionScope;

@Mojo(name = "checksum",
        defaultPhase = LifecyclePhase.GENERATE_RESOURCES,
        requiresDependencyResolution = ResolutionScope.COMPILE)
public class EsmProjectCalculateChecksumMojo extends AbstractEsmProjectMojo {

    @Override
    public void performExecutionOnEsmParameters(EsmGeneratorParameter.EsmGeneratorParameterBuilder psmGeneratorParameterBuilder) throws Exception {
        EsmGenerator.recalculateChecksumForDirectory(psmGeneratorParameterBuilder);
    }
}
