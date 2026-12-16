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
    @DisplayName("TP-69 reference judo.sh selects Maven through JUDO_MVN with the mvnw default")
    void referenceJudoShMavenSelection() throws Exception {
        for (Path project : ToolchainTestSupport.referenceProjects()) {
            String judo = ToolchainTestSupport.text(project.resolve("judo.sh"));
            assertTrue(judo.contains("MVN=\"$PROJECT_ROOT/mvnw\""), "mvnw must be the default Maven");
            assertTrue(judo.contains("mvnd | mvnd.cmd | mvnd.exe)"), "JUDO_MVN may name only mvnd");
            assertFalse(judo.contains("install_maven_wrapper"), "no hand-made wrapper installation");
            assertFalse(judo.contains("refresh_root_gitignore"), "no root .gitignore refresh in judo.sh");
            assertTrue(judo.contains("JUDO_SDKMAN"), "JUDO_SDKMAN=0 must skip sdkman");

            Pattern commandPosition = Pattern.compile("(^|\\$\\(|;|&&|\\|\\|)\\s*mvnd?\\s+(?![|)])");
            for (String line : judo.split("\n")) {
                assertFalse(commandPosition.matcher(line).find(), "bare mvn/mvnd command in judo.sh: " + line);
            }

            int resolve = lineOf(judo, "resolve_maven");
            int parse = lineOf(judo, "parse_command_args");
            int sdkman = lineOf(judo, "setup_sdkman");
            assertTrue(resolve > 0 && resolve < parse && parse < sdkman,
                    "JUDO_MVN validation and argument parsing must precede setup_sdkman (" + resolve + "," + parse
                            + "," + sdkman + ")");
        }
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
    @DisplayName("TP-69 committed scripts and module docs run Maven through ./mvnw, never a bare mvn/mvnd")
    void committedScriptsAndDocsUseTheWrapper() throws Exception {
        // mvnd is opt-in through JUDO_MVN / MVN; a bare mvn or mvnd in command position (line start or after &&, ||, ; or $() is a defect.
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
