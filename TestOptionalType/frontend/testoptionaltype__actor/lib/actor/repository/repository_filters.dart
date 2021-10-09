//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestOptionalType::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  String,
  Boolean,
  Integer,
}

TestOptionalTypeExtensionFilterByString createFilterByString(FilterStore filterStore) {
  TestOptionalTypeExtensionFilterByString filter = TestOptionalTypeExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestOptionalTypeExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestOptionalTypeExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ =
        filterStore.filterOperation.toEnum<TestOptionalTypeExtensionFilterByStringOperatorEnum>(TestOptionalTypeExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

TestOptionalTypeExtensionFilterByBoolean createFilterByBoolean(FilterStore filterStore) {
  TestOptionalTypeExtensionFilterByBoolean filter = TestOptionalTypeExtensionFilterByBoolean();

  filter.value = filterStore.filterValue as bool;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestOptionalTypeExtensionFilterByBooleanOperatorEnum>(TestOptionalTypeExtensionFilterByBooleanOperatorEnum.values);

  return filter;
}

TestOptionalTypeExtensionFilterByInteger createFilterByInteger(FilterStore filterStore) {
  TestOptionalTypeExtensionFilterByInteger filter = TestOptionalTypeExtensionFilterByInteger();

  filter.value = filterStore.filterValue as int;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestOptionalTypeExtensionFilterByIntegerOperatorEnum>(TestOptionalTypeExtensionFilterByIntegerOperatorEnum.values);

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.String: createFilterByString,
  filter_key.Boolean: createFilterByBoolean,
  filter_key.Integer: createFilterByInteger,
};
