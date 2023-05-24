package hu.blackbelt.judo.tatami.itests.template;

import hu.blackbelt.judo.generator.commons.StaticMethodValueResolver;
import hu.blackbelt.judo.generator.commons.ThreadLocalContextHolder;
import hu.blackbelt.judo.generator.commons.annotations.ContextAccessor;
import hu.blackbelt.judo.generator.commons.annotations.TemplateHelper;

import java.util.Map;

/**
 * The handlebars context inaccessible in helpers / value resolvers
 * because there is no state for them. The ThreadLocal is used
 * to init variable values from template execution.
 */
@TemplateHelper
@ContextAccessor
public class StoredVariableHelper extends StaticMethodValueResolver {

    public static void bindContext(Map<String, ?> context) {
        ThreadLocalContextHolder.bindContext(context);
    }

    public static synchronized String getApiPrefixLocal() {
        return (String) ThreadLocalContextHolder.getVariable("apiPrefix");
    }

    public static synchronized Boolean isGenerateOptionalTypes() {
        return Boolean.parseBoolean((String) ThreadLocalContextHolder.getVariable("generateOptionalTypes"));
    }

    public static synchronized Boolean isGeneratePayloadValidator() {
        return Boolean.parseBoolean((String) ThreadLocalContextHolder.getVariable("generatePayloadValidator"));
    }

    public static synchronized Boolean isDebugPrint() {
        return Boolean.parseBoolean((String) ThreadLocalContextHolder.getVariable("debugPrint"));
    }

}
