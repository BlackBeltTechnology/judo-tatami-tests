package hu.blackbelt.judo.tatami.itests.template;

import static hu.blackbelt.judo.tatami.itests.template.ToolchainTestSupport.TEMPLATE_DIR;
import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Static check of the product-test reference projects (change project-local-toolchain, JNG-6469, test-plan TP-69):
 * the regenerated root of every project under {@code models/} satisfies the toolchain contract of the ESM fullstack
 * template, and the defaults this generator-template duplicates equal the defaults of that template.
 */
class ToolchainContractTest {

    private static final List<String> TOOLCHAIN_FILES = List.of(
            "mvnw", "mvnw.cmd", ".mvn/wrapper/maven-wrapper.properties", "pnpmw", "pnpmw.cmd", ".gitattributes",
            ".sdkmanrc");

    /** Template -> default pairs that must agree with the ESM template: helper method, ESM constant. */
    private static final Map<String, String> DEFAULTS = Map.of(
            "toolchainMavenVersion", "DEFAULT_MAVEN_VERSION",
            "toolchainMavenRepoUrl", "DEFAULT_MAVEN_REPO_URL",
            "toolchainNodeVersion", "DEFAULT_NODE_VERSION",
            "toolchainPnpmVersion", "DEFAULT_PNPM_VERSION",
            "toolchainFrontendPluginVersion", "DEFAULT_FRONTEND_PLUGIN_VERSION",
            "toolchainSdkmanJava", "DEFAULT_SDKMAN_JAVA",
            "toolchainSdkmanMvnd", "DEFAULT_SDKMAN_MVND");

    private static String helper(String method) throws ReflectiveOperationException {
        return (String) Class.forName(ModelHelper.class.getName()).getMethod(method).invoke(null);
    }

    @Test
    @DisplayName("TP-69 duplicated defaults equal the ESM template defaults")
    void defaultsEqualEsmTemplateDefaults() throws Exception {
        for (Map.Entry<String, String> entry : DEFAULTS.entrySet()) {
            assertEquals(ToolchainTestSupport.esmDefault(entry.getValue()), helper(entry.getKey()),
                    "ModelHelper." + entry.getKey() + " must equal the ESM template " + entry.getValue());
        }
    }

    @Test
    @DisplayName("TP-69 shared wrapper templates are byte-identical to the ESM template's")
    void sharedTemplatesAreByteIdentical() throws Exception {
        Map<String, String> shared = Map.of(
                "mvnw.hbs", "mvnw.hbs",
                "mvnw.cmd.hbs", "mvnw.cmd.hbs",
                "mvn/wrapper/maven-wrapper.properties.hbs", "mvn/wrapper/maven-wrapper.properties.hbs",
                "pnpmw.hbs", "pnpmw.hbs",
                "pnpmw.cmd.hbs", "pnpmw.cmd.hbs",
                "sdkmanrc.hbs", "sdkmanrc.hbs");
        for (Map.Entry<String, String> entry : shared.entrySet()) {
            Path ours = ToolchainTestSupport.repoRoot().resolve(TEMPLATE_DIR).resolve(entry.getKey());
            assertTrue(Files.isRegularFile(ours), "missing template " + ours);
            byte[] theirs = ToolchainTestSupport.esmRootResource(entry.getValue());
            assertNotNull(theirs, "ESM template resource not on the test classpath: " + entry.getValue());
            assertArrayEquals(theirs, Files.readAllBytes(ours), entry.getKey() + " differs from the ESM template");
        }
    }

    @Test
    @DisplayName("TP-69 reference root carries the wrappers, .gitattributes and .sdkmanrc")
    void referenceRootCarriesToolchainFiles() throws Exception {
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            for (String file : TOOLCHAIN_FILES) {
                assertTrue(Files.isRegularFile(project.resolve(file)), project.getFileName() + ": missing " + file);
            }
            assertFalse(Files.exists(project.resolve(".mvn/wrapper/maven-wrapper.jar")),
                    project.getFileName() + ": the wrapper is script only (no jar)");
            for (String executable : List.of("mvnw", "pnpmw", "judo.sh")) {
                assertTrue(Files.isExecutable(project.resolve(executable)),
                        project.getFileName() + "/" + executable + " must be executable");
            }
        }
    }

    @Test
    @DisplayName("TP-69 reference root line endings: .cmd CRLF, scripts LF")
    void referenceRootLineEndings() throws Exception {
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            for (String cmd : List.of("mvnw.cmd", "pnpmw.cmd")) {
                assertTrue(ToolchainTestSupport.allCrlf(ToolchainTestSupport.text(project.resolve(cmd))),
                        project.getFileName() + "/" + cmd + " must be CRLF on every line");
            }
            for (String script : List.of("mvnw", "pnpmw", "judo.sh", ".sdkmanrc", ".gitattributes",
                    ".mvn/wrapper/maven-wrapper.properties")) {
                assertFalse(ToolchainTestSupport.text(project.resolve(script)).contains("\r"),
                        project.getFileName() + "/" + script + " must not contain CR");
            }
            String attributes = ToolchainTestSupport.text(project.resolve(".gitattributes"));
            for (String rule : List.of("*.cmd text eol=crlf", "mvnw text eol=lf", "pnpmw text eol=lf",
                    "*.sh text eol=lf")) {
                assertTrue(attributes.lines().anyMatch(rule::equals), ".gitattributes lacks rule: " + rule);
            }
        }
    }

    @Test
    @DisplayName("TP-69 reference root pins the ESM template defaults")
    void referenceRootPinsTemplateDefaults() throws Exception {
        String maven = ToolchainTestSupport.esmDefault("DEFAULT_MAVEN_VERSION");
        String repo = ToolchainTestSupport.esmDefault("DEFAULT_MAVEN_REPO_URL");
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            String properties = ToolchainTestSupport.text(project.resolve(".mvn/wrapper/maven-wrapper.properties"));
            assertTrue(properties.contains("distributionType=only-script"), "wrapper must be script only");
            assertTrue(properties.contains("distributionUrl=" + repo + "/org/apache/maven/apache-maven/" + maven
                    + "/apache-maven-" + maven + "-bin.zip"), "distributionUrl must be Maven " + maven);

            assertEquals(List.of("java=" + ToolchainTestSupport.esmDefault("DEFAULT_SDKMAN_JAVA"),
                            "mvnd=" + ToolchainTestSupport.esmDefault("DEFAULT_SDKMAN_MVND")),
                    ToolchainTestSupport.text(project.resolve(".sdkmanrc")).lines().toList(),
                    ".sdkmanrc pins the JDK and mvnd only, never a maven");

            String pnpmw = ToolchainTestSupport.text(project.resolve("pnpmw"));
            assertEquals(ToolchainTestSupport.esmDefault("DEFAULT_NODE_VERSION"), shellValue(pnpmw, "PNPMW_NODE_VERSION"));
            assertEquals(ToolchainTestSupport.esmDefault("DEFAULT_PNPM_VERSION"), shellValue(pnpmw, "PNPMW_PNPM_VERSION"));
            assertEquals(ToolchainTestSupport.esmDefault("DEFAULT_FRONTEND_PLUGIN_VERSION"),
                    shellValue(pnpmw, "PNPMW_FRONTEND_PLUGIN_VERSION"));
        }
    }

    @Test
    @DisplayName("TP-69 reference judo.sh selects Maven through JUDO_MVN with the mvnd default and the mvnw fallback")
    void referenceJudoShMavenSelection() throws Exception {
        // change mvnd-default: the generator-template source and every regenerated reference root carry the same selection
        assertMavenSelection("generator-template judo.sh.hbs",
                ToolchainTestSupport.text(ToolchainTestSupport.repoRoot().resolve(TEMPLATE_DIR + "/judo.sh.hbs")));
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            assertMavenSelection(project.getFileName() + "/judo.sh",
                    ToolchainTestSupport.text(project.resolve("judo.sh")));
        }
    }

    private static void assertMavenSelection(String label, String judo) {
        assertTrue(judo.contains("MVN=\"$PROJECT_ROOT/mvnw\""), label + ": mvnw is the fallback and the wrapper Maven");
        assertTrue(judo.contains("mvnd | mvnd.cmd | mvnd.exe)"), label + ": JUDO_MVN may name mvnd");
        assertTrue(judo.contains("mvnw | mvnw.cmd)"), label + ": JUDO_MVN may name the project wrapper (JUDO_MVN=mvnw)");
        assertFalse(judo.contains("install_maven_wrapper"), label + ": no hand-made wrapper installation");
        assertFalse(judo.contains("refresh_root_gitignore"), label + ": no root .gitignore refresh in judo.sh");
        assertTrue(judo.contains("JUDO_SDKMAN"), label + ": JUDO_SDKMAN=0 must skip sdkman");

        Pattern commandPosition = Pattern.compile("(^|\\$\\(|;|&&|\\|\\|)\\s*mvnd?\\s+(?![|)])");
        // the usage text (a prose heredoc between ENVIRONMENT: and EXAMPLES:) describes mvnd, it does not run it
        String scripted = judo.substring(0, judo.indexOf("ENVIRONMENT:")) + judo.substring(judo.indexOf("EXAMPLES:"));
        for (String line : scripted.split("\n")) {
            assertFalse(commandPosition.matcher(line).find(), label + ": bare mvn/mvnd command in judo.sh: " + line);
        }

        // M1: JUDO_MVN is validated (syntax only) before the usage, the profile and sdkman; resolution is lazy
        int validate = lineOf(judo, "validate_judo_mvn");
        int usage = lineOf(judo, "[ $# -eq 0 ] && print-help && exit 0");
        int envArgs = lineOf(judo, "parse_env_args");
        int parse = lineOf(judo, "parse_command_args");
        int sdkman = lineOf(judo, "setup_sdkman");
        assertTrue(validate > 0 && validate < usage && validate < envArgs && envArgs < parse && parse < sdkman,
                label + ": validate_judo_mvn must precede the usage, the profile and setup_sdkman (" + validate + ","
                        + usage + "," + envArgs + "," + parse + "," + sdkman + ")");
        assertEquals(-1, lineOf(judo, "resolve_maven"), label + ": no top-level resolve_maven (resolution is lazy)");

        String resolve = String.join("\n", function(judo, "resolve_maven"));
        assertTrue(resolve.contains("MVN_RESOLVED"), label + ": resolve_maven resolves once");
        assertTrue(resolve.contains("command -v mvnd"), label + ": unset JUDO_MVN picks mvnd when it is available");
        assertTrue(resolve.contains("mvnd.cmd"), label + ": MSYS mvnd.cmd");
        assertEquals(2, resolve.split("command -v mvnd.cmd", -1).length - 1,
                label + ": MSYS mvnd.cmd is tried in the default branch and for an explicit bare JUDO_MVN=mvnd");
        assertTrue(resolve.contains("JUDO_MVN=mvnw"), label + ": the notice and the failure name the wrapper switch");
        function(judo, "resolve_maven").stream().filter(l -> l.contains("echo") && !l.contains(">&2")).forEach(l -> {
            throw new AssertionError(label + ": a resolve_maven message not on stderr: " + l);
        });
        assertTrue(function(judo, "stop_maven_daemon").stream().anyMatch(l -> l.contains("MVN_IS_MVND -eq 1")),
                label + ": daemon stop/purge whenever the selected Maven is mvnd");

        // resolve_maven right before the first Maven invocation of every build command
        for (String function : List.of("upgrade_postgresql_schema", "build")) {
            List<String> body = function(judo, function);
            int resolveAt = indexOfTrimmed(body, "resolve_maven");
            int use = -1;
            for (int i = 0; i < body.size() && use < 0; i++) {
                if (body.get(i).contains("\"$MVN\"")) {
                    use = i;
                }
            }
            assertTrue(resolveAt >= 0 && use > resolveAt, label + ": " + function + ": resolve_maven before \"$MVN\"");
        }
        int selfUpdate = judo.indexOf("    sdkman_selfupdate\n    resolve_maven\n    stop_maven_daemon");
        assertTrue(selfUpdate > 0, label + ": update: sdkman_selfupdate, then resolve_maven, then the daemon stop");
        for (String flag : List.of("generateRoot", "generate")) {
            assertTrue(judo.contains("if [ $" + flag + " -eq 1 ]; then\n    resolve_maven\n    stop_maven_daemon"),
                    label + ": " + flag + ": resolve_maven before the daemon stop and the first Maven invocation");
        }
        int versionBlock = judo.indexOf("if [ $versionOnly -eq 1 ]; then");
        assertFalse(judo.substring(versionBlock, judo.indexOf("fi\n", versionBlock)).contains("resolve_maven"),
                label + ": version resolves nothing");

        // usage: mvnd default, embedded Maven, the wrapper switch
        String usageText = judo.substring(judo.indexOf("ENVIRONMENT:"), judo.indexOf("EXAMPLES:"));
        assertTrue(usageText.contains("JUDO_MVN=mvnw"), label + ": usage names the wrapper switch");
        assertTrue(usageText.toLowerCase().contains("default"), label + ": usage names mvnd as the default");
        assertTrue(usageText.toLowerCase().contains("embedded maven"), label + ": usage: mvnd has its own embedded Maven");
        assertTrue(usageText.toLowerCase().contains("falls back to ./mvnw"), label + ": usage names the fallback");
    }

    @Test
    @DisplayName("TP-69 every goal@execution-id reference judo.sh invokes exists in the pom it is aimed at")
    void referenceJudoShExecutionsExistInRootPom() throws Exception {
        // Invocations aimed at the generated application (-f ${APP_DIR}) resolve against application/pom.xml. That
        // pom is generated by the build and not committed, so it is checked only when it is present.
        Pattern execution = Pattern.compile("[\\w.${}-]+:[\\w-]+@([\\w.-]+)");
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            String rootPom = ToolchainTestSupport.text(project.resolve("pom.xml"));
            Path applicationPomFile = project.resolve("application/pom.xml");
            String applicationPom = Files.isRegularFile(applicationPomFile)
                    ? ToolchainTestSupport.text(applicationPomFile) : null;
            for (String line : ToolchainTestSupport.text(project.resolve("judo.sh")).split("\n")) {
                boolean aimedAtApplication = line.contains("-f ${APP_DIR}");
                if (aimedAtApplication && applicationPom == null) {
                    continue;
                }
                String pom = aimedAtApplication ? applicationPom : rootPom;
                Matcher matcher = execution.matcher(line);
                while (matcher.find()) {
                    assertTrue(pom.contains("<id>" + matcher.group(1) + "</id>"), project.getFileName()
                            + "/judo.sh invokes execution '" + matcher.group(1) + "' that the "
                            + (aimedAtApplication ? "application/pom.xml" : "root pom") + " lacks: " + line.trim());
                }
            }
        }
    }

    @Test
    @DisplayName("TP-69 reference .gitignore ignores .nodejs and no toolchain file")
    void referenceGitignore() throws Exception {
        assertTrue(ToolchainTestSupport.text(ToolchainTestSupport.repoRoot().resolve(TEMPLATE_DIR + "/gitignore.hbs"))
                .lines().anyMatch(".nodejs"::equals), "gitignore.hbs must ignore .nodejs");
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            assertTrue(ToolchainTestSupport.text(project.resolve(".gitignore")).lines().anyMatch(".nodejs"::equals),
                    project.getFileName() + "/.gitignore must ignore .nodejs");
            for (String file : TOOLCHAIN_FILES) {
                String relative = ToolchainTestSupport.repoRoot().relativize(project.resolve(file)).toString();
                int exit = ToolchainTestSupport.git("check-ignore", "--no-index", "-q", "--", relative).exitCode();
                assertEquals(1, exit, relative + " must not be ignored by git");
            }
        }
    }

    @Test
    @DisplayName("TP-69 committed scripts and module docs run Maven through ./mvnw or $MVN, never a bare mvn/mvnd")
    void committedScriptsAndDocsUseTheWrapper() throws Exception {
        // mvnd is the default through $MVN (JUDO_MVN selects, ./mvnw is the fallback); a bare mvn or mvnd in command position (line start or after &&, ||, ; or $() is a defect.
        Pattern bare = Pattern.compile("(^|&&|\\|\\||;|\\$\\()\\s*(\\$ )?mvnd?(\\s+(?![|)\\s])|$)");
        List<Path> files = new java.util.ArrayList<>();
        Path root = ToolchainTestSupport.repoRoot();
        try (var stream = Files.list(root)) {
            stream.filter(f -> f.getFileName().toString().endsWith(".sh")).forEach(files::add);
        }
        for (String doc : List.of("README.md", "AGENTS.md", "CONTRIBUTING.md")) {
            files.add(root.resolve(doc));
        }
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            try (var stream = Files.list(project)) {
                stream.filter(f -> f.getFileName().toString().endsWith(".sh")
                        && !f.getFileName().toString().equals("judo.sh")).forEach(files::add);
            }
        }
        for (Path file : files) {
            int number = 0;
            for (String line : ToolchainTestSupport.text(file).split("\n")) {
                number++;
                assertFalse(bare.matcher(line).find(),
                        root.relativize(file) + ":" + number + " bare mvn/mvnd, use ./mvnw: " + line.trim());
            }
        }
    }

    @Test
    @DisplayName("TP-69 build scripts default to mvnd, JUDO_MVN=mvnw switches, mvnd missing falls back with one notice")
    void buildScriptsDefaultToMvnd() throws Exception {
        Path root = ToolchainTestSupport.repoRoot();
        String library = ToolchainTestSupport.text(root.resolve("toolchain-env.sh"));
        assertTrue(library.contains("command -v mvnd"), "toolchain-env.sh: mvnd is the default when available");
        assertEquals(2, library.split("command -v mvnd.cmd", -1).length - 1,
                "toolchain-env.sh: MSYS mvnd.cmd in the default branch and for an explicit bare JUDO_MVN=mvnd");
        assertTrue(library.contains("JUDO_MVN=mvnw"), "toolchain-env.sh: names the wrapper switch");
        assertTrue(library.contains("mvnw | mvnw.cmd)"), "toolchain-env.sh: JUDO_MVN=mvnw is accepted");
        assertTrue(library.contains("mvnd | mvnd.cmd | mvnd.exe)"), "toolchain-env.sh: JUDO_MVN=mvnd is accepted");
        assertTrue(library.contains("JUDO_SDKMAN"), "toolchain-env.sh: JUDO_SDKMAN=0 skips sdkman");
        assertTrue(library.contains("exit 22"), "toolchain-env.sh: an invalid JUDO_MVN is rejected");
        assertTrue(library.lines().noneMatch(l -> l.contains("sdk env") && !l.contains("||")),
                "toolchain-env.sh: sdk env is guarded (set -e)");
        assertTrue(library.lines().noneMatch(l -> l.contains("sdkman-init.sh") && l.contains("source") && !l.contains("||")),
                "toolchain-env.sh: sourcing sdkman is guarded (set -e)");
        for (String script : List.of("regenerate-project.sh", "full-build-parallel.sh", "full-build-frontend-models.sh")) {
            String text = ToolchainTestSupport.text(root.resolve(script));
            assertTrue(text.lines().anyMatch(l -> l.contains("toolchain-env.sh")), script + ": sources toolchain-env.sh");
            assertTrue(text.lines().anyMatch(l -> l.contains("validate_judo_mvn")), script + ": validates JUDO_MVN first");
            assertTrue(text.lines().anyMatch(l -> l.contains("setup_sdkman")), script + ": sdkman through the guarded helper");
            assertTrue(text.lines().anyMatch(l -> l.contains("resolve_maven")), script + ": resolves Maven after sdkman");
            assertTrue(text.lines().noneMatch(l -> l.trim().startsWith("sdk ")), script + ": no unguarded sdk call");
            assertTrue(text.lines().noneMatch(l -> l.contains("JUDO_MVN\" = \"mvnd\"") || l.contains("opt-in")),
                    script + ": mvnd is the default, not an opt-in");
            assertTrue(text.indexOf("validate_judo_mvn") < text.indexOf("setup_sdkman")
                    && text.indexOf("setup_sdkman") < text.indexOf("resolve_maven"),
                    script + ": validate_judo_mvn, setup_sdkman, resolve_maven in this order");
        }
    }

    @Test
    @DisplayName("TP-69 module docs name mvnd as the default and JUDO_MVN=mvnw as the wrapper switch")
    void moduleDocsNameMvndDefault() throws Exception {
        Path root = ToolchainTestSupport.repoRoot();
        for (String doc : List.of("README.md", "AGENTS.md", "CONTRIBUTING.md")) {
            List<String> lines = ToolchainTestSupport.text(root.resolve(doc)).lines().toList();
            assertTrue(lines.stream().anyMatch(l -> l.contains("mvnd") && l.contains("JUDO_MVN")
                            && l.toLowerCase().contains("default")),
                    doc + ": a line names mvnd as the default together with JUDO_MVN");
            assertTrue(lines.stream().anyMatch(l -> l.contains("JUDO_MVN=mvnw") && l.contains("./mvnw")),
                    doc + ": a line names JUDO_MVN=mvnw and ./mvnw");
            assertTrue(lines.stream().noneMatch(l -> l.contains("opt-in") && l.contains("mvnd")
                            && !l.contains("fallback")),
                    doc + ": mvnd is no longer described as opt-in");
        }
    }

    /** Body lines of a shell function ({@code name () {} up to the closing brace at column 0). */
    private static List<String> function(String script, String name) {
        List<String> body = new java.util.ArrayList<>();
        boolean inside = false;
        for (String line : script.split("\n")) {
            if (!inside && line.startsWith(name + " () {")) {
                inside = true;
            } else if (inside && line.equals("}")) {
                return body;
            } else if (inside) {
                body.add(line);
            }
        }
        assertTrue(inside, "function " + name + " not found");
        return body;
    }

    private static int indexOfTrimmed(List<String> lines, String trimmed) {
        for (int i = 0; i < lines.size(); i++) {
            if (lines.get(i).trim().equals(trimmed)) {
                return i;
            }
        }
        return -1;
    }

    /** 1-based number of the first line that is exactly the given command at column 0 (not a function definition). */
    private static int lineOf(String script, String command) {
        String[] lines = script.split("\n");
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].equals(command)) {
                return i + 1;
            }
        }
        return -1;
    }

    private static String shellValue(String script, String name) throws IOException {
        Matcher matcher = Pattern.compile("^" + name + "=\"([^\"]*)\"$", Pattern.MULTILINE).matcher(script);
        assertTrue(matcher.find(), name + " not assigned in pnpmw");
        return matcher.group(1);
    }
}
