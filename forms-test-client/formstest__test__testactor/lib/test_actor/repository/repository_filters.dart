//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: FormsTest::test::TestActor

part of testActor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  String,
  Integer,
  Boolean,
  Date,
  Text,
  Timestamp,
}

FormsTestExtensionFilterByString createFilterByString(FilterStore filterStore) {
  FormsTestExtensionFilterByString filter = FormsTestExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = FormsTestExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = FormsTestExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ = filterStore.filterOperation.toEnum<FormsTestExtensionFilterByStringOperatorEnum>(FormsTestExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

FormsTestExtensionFilterByInteger createFilterByInteger(FilterStore filterStore) {
  FormsTestExtensionFilterByInteger filter = FormsTestExtensionFilterByInteger();

  filter.value = filterStore.filterValue as int;
  filter.operator_ = filterStore.filterOperation.toEnum<FormsTestExtensionFilterByIntegerOperatorEnum>(FormsTestExtensionFilterByIntegerOperatorEnum.values);

  return filter;
}

FormsTestExtensionFilterByBoolean createFilterByBoolean(FilterStore filterStore) {
  FormsTestExtensionFilterByBoolean filter = FormsTestExtensionFilterByBoolean();

  filter.value = filterStore.filterValue as bool;
  filter.operator_ = filterStore.filterOperation.toEnum<FormsTestExtensionFilterByBooleanOperatorEnum>(FormsTestExtensionFilterByBooleanOperatorEnum.values);

  return filter;
}

FormsTestExtensionFilterByDate createFilterByDate(FilterStore filterStore) {
  FormsTestExtensionFilterByDate filter = FormsTestExtensionFilterByDate();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ = filterStore.filterOperation.toEnum<FormsTestExtensionFilterByDateOperatorEnum>(FormsTestExtensionFilterByDateOperatorEnum.values);

  return filter;
}

FormsTestExtensionFilterByText createFilterByText(FilterStore filterStore) {
  FormsTestExtensionFilterByText filter = FormsTestExtensionFilterByText();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = FormsTestExtensionFilterByTextOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = FormsTestExtensionFilterByTextOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ = filterStore.filterOperation.toEnum<FormsTestExtensionFilterByTextOperatorEnum>(FormsTestExtensionFilterByTextOperatorEnum.values);
  }

  return filter;
}

FormsTestExtensionFilterByTimestamp createFilterByTimestamp(FilterStore filterStore) {
  FormsTestExtensionFilterByTimestamp filter = FormsTestExtensionFilterByTimestamp();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ =
      filterStore.filterOperation.toEnum<FormsTestExtensionFilterByTimestampOperatorEnum>(FormsTestExtensionFilterByTimestampOperatorEnum.values);

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.String: createFilterByString,
  filter_key.Integer: createFilterByInteger,
  filter_key.Boolean: createFilterByBoolean,
  filter_key.Date: createFilterByDate,
  filter_key.Text: createFilterByText,
  filter_key.Timestamp: createFilterByTimestamp,
};
