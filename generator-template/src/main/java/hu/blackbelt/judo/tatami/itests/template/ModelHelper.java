package hu.blackbelt.judo.tatami.itests.template;

import hu.blackbelt.judo.generator.commons.StaticMethodValueResolver;
import hu.blackbelt.judo.generator.commons.annotations.TemplateHelper;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Actor;
import hu.blackbelt.judo.tatami.itests.generator.engine.model.Model;

import java.util.List;

@TemplateHelper
public class ModelHelper extends StaticMethodValueResolver {

    public static String string(String str) {
        return str;
    }

    public static String pathName(String fqName) {
        return fqName
                .replaceAll("\\.", "__")
                .replaceAll("::", "__")
                .replaceAll("#", "__")
                .replaceAll("/", "__")
                .replaceAll("([a-z])([A-Z]+)", "$1_$2")
                .toLowerCase();
    }
    public static String urlName(String fqName) {
        return fqName
                .replaceAll("\\.", "/")
                .replaceAll("::", "/")
                .replaceAll("#", "/");
    }
    public static String envName(String fqName) {
        return fqName
                .replaceAll("\\.", "_")
                .replaceAll("::", "_")
                .replaceAll("/", "_")
                .toUpperCase();
    }

    public static String modelName(String actorName) {
        return actorName.split("::", 2)[0];
    }

    /** Path segment of the actor's frontend: its simple name, as in the {@code Web-ContextPath} of the frontend modules. */
    public static String actorPath(String actorName) {
        return actorName.replaceFirst("^.*::", "");
    }

    public static List<Actor> testActors(List<Model> models) {
        return models.stream()
                .filter(model -> Boolean.TRUE.equals(model.getPlaywrightTest()))
                .flatMap(model -> model.getActors().stream())
                .filter(actor -> Boolean.TRUE.equals(actor.getTestActor()))
                .toList();
    }

    public static List<Model> generateGitIgnore(List<Model> models) {
        return models.stream().filter(model -> model.getSkipGitIgnore() == null || !model.getSkipGitIgnore()).toList();
    }

    // ---------- project-local toolchain defaults (change project-local-toolchain, JNG-6469) ----------
    // The reference projects mirror the root contract of the ESM fullstack template. These defaults are DUPLICATED
    // from its StoredVariableHelper (DEFAULT_*); ToolchainContractTest fails when they drift apart.

    /** Maven version of the generated {@code mvnw} (script-only wrapper). */
    public static String toolchainMavenVersion() {
        return "3.9.10";
    }

    /** Repository the generated {@code mvnw} downloads Maven from (mirrors work through MVNW_REPOURL). */
    public static String toolchainMavenRepoUrl() {
        return "https://repo.maven.apache.org/maven2";
    }

    /** Node version pinned in the generated {@code pnpmw}. */
    public static String toolchainNodeVersion() {
        return "24.13.1";
    }

    /** pnpm version pinned in the generated {@code pnpmw}. */
    public static String toolchainPnpmVersion() {
        return "10.15.0";
    }

    /** frontend-maven-plugin version the generated {@code pnpmw} provisions {@code .nodejs} with. */
    public static String toolchainFrontendPluginVersion() {
        return "1.12.1";
    }

    /** JDK pinned in {@code .sdkmanrc}. */
    public static String toolchainSdkmanJava() {
        return "21.0.7-zulu";
    }

    /** mvnd pinned in {@code .sdkmanrc}. No Maven is pinned: that is {@code ./mvnw}. */
    public static String toolchainSdkmanMvnd() {
        return "1.0.2";
    }

}
