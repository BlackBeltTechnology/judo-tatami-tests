//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestReadOnly::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  Integer,
  String,
  Material,
  Boolean,
  Double,
  Timestamp,
  Date,
}

TestReadOnlyExtensionFilterByInteger createFilterByInteger(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByInteger filter = TestReadOnlyExtensionFilterByInteger();

  filter.value = filterStore.filterValue as int;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByIntegerOperatorEnum>(TestReadOnlyExtensionFilterByIntegerOperatorEnum.values);

  return filter;
}

TestReadOnlyExtensionFilterByString createFilterByString(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByString filter = TestReadOnlyExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestReadOnlyExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestReadOnlyExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ =
        filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByStringOperatorEnum>(TestReadOnlyExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

TestReadOnlyExtensionFilterByMaterial createFilterByMaterial(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByMaterial filter = TestReadOnlyExtensionFilterByMaterial();

  filter.value = (filterStore.filterValue.toString().split('.').last)
      .toEnum<TestReadOnlyExtensionFilterByMaterialValueEnum>(TestReadOnlyExtensionFilterByMaterialValueEnum.values);
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByMaterialOperatorEnum>(TestReadOnlyExtensionFilterByMaterialOperatorEnum.values);

  return filter;
}

TestReadOnlyExtensionFilterByBoolean createFilterByBoolean(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByBoolean filter = TestReadOnlyExtensionFilterByBoolean();

  filter.value = filterStore.filterValue as bool;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByBooleanOperatorEnum>(TestReadOnlyExtensionFilterByBooleanOperatorEnum.values);

  return filter;
}

TestReadOnlyExtensionFilterByDouble createFilterByDouble(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByDouble filter = TestReadOnlyExtensionFilterByDouble();

  filter.value = filterStore.filterValue as double;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByDoubleOperatorEnum>(TestReadOnlyExtensionFilterByDoubleOperatorEnum.values);

  return filter;
}

TestReadOnlyExtensionFilterByTimestamp createFilterByTimestamp(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByTimestamp filter = TestReadOnlyExtensionFilterByTimestamp();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ =
      filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByTimestampOperatorEnum>(TestReadOnlyExtensionFilterByTimestampOperatorEnum.values);

  return filter;
}

TestReadOnlyExtensionFilterByDate createFilterByDate(FilterStore filterStore) {
  TestReadOnlyExtensionFilterByDate filter = TestReadOnlyExtensionFilterByDate();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ = filterStore.filterOperation.toEnum<TestReadOnlyExtensionFilterByDateOperatorEnum>(TestReadOnlyExtensionFilterByDateOperatorEnum.values);

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.Integer: createFilterByInteger,
  filter_key.String: createFilterByString,
  filter_key.Material: createFilterByMaterial,
  filter_key.Boolean: createFilterByBoolean,
  filter_key.Double: createFilterByDouble,
  filter_key.Timestamp: createFilterByTimestamp,
  filter_key.Date: createFilterByDate,
};
