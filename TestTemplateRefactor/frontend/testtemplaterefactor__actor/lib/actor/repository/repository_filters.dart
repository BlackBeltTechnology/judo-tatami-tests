//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  String,
}

TestTemplateRefactorExtensionFilterByString createFilterByString(FilterStore filterStore) {
  TestTemplateRefactorExtensionFilterByString filter = TestTemplateRefactorExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestTemplateRefactorExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestTemplateRefactorExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ = filterStore.filterOperation
        .toEnum<TestTemplateRefactorExtensionFilterByStringOperatorEnum>(TestTemplateRefactorExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.String: createFilterByString,
};
