//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestTransientFields::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  Date,
  String,
}

TestTransientFieldsExtensionFilterByDate createFilterByDate(FilterStore filterStore) {
  TestTransientFieldsExtensionFilterByDate filter = TestTransientFieldsExtensionFilterByDate();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestTransientFieldsExtensionFilterByDateOperatorEnum>(TestTransientFieldsExtensionFilterByDateOperatorEnum.values);

  return filter;
}

TestTransientFieldsExtensionFilterByString createFilterByString(FilterStore filterStore) {
  TestTransientFieldsExtensionFilterByString filter = TestTransientFieldsExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestTransientFieldsExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestTransientFieldsExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ = filterStore.filterOperation
        .toEnum<TestTransientFieldsExtensionFilterByStringOperatorEnum>(TestTransientFieldsExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.Date: createFilterByDate,
  filter_key.String: createFilterByString,
};
