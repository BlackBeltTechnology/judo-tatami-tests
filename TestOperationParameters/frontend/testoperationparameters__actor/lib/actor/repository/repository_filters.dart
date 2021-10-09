//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

enum filter_key {
  Boolean,
  String,
  Integer,
  FlowerType,
  Date,
  GardenType,
  Purpose,
}

TestOperationParametersExtensionFilterByBoolean createFilterByBoolean(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByBoolean filter = TestOperationParametersExtensionFilterByBoolean();

  filter.value = filterStore.filterValue as bool;
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByBooleanOperatorEnum>(TestOperationParametersExtensionFilterByBooleanOperatorEnum.values);

  return filter;
}

TestOperationParametersExtensionFilterByString createFilterByString(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByString filter = TestOperationParametersExtensionFilterByString();

  if (filterStore.filterOperation == 'contain') {
    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestOperationParametersExtensionFilterByStringOperatorEnum.like;
  } else if (filterStore.filterOperation == 'beginWith') {
    filter.value = (filterStore.filterValue ?? '') + '%';
    filter.operator_ = TestOperationParametersExtensionFilterByStringOperatorEnum.like;
  } else {
    filter.value = filterStore.filterValue as String;
    filter.operator_ = filterStore.filterOperation
        .toEnum<TestOperationParametersExtensionFilterByStringOperatorEnum>(TestOperationParametersExtensionFilterByStringOperatorEnum.values);
  }

  return filter;
}

TestOperationParametersExtensionFilterByInteger createFilterByInteger(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByInteger filter = TestOperationParametersExtensionFilterByInteger();

  filter.value = filterStore.filterValue as int;
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByIntegerOperatorEnum>(TestOperationParametersExtensionFilterByIntegerOperatorEnum.values);

  return filter;
}

TestOperationParametersExtensionFilterByFlowerType createFilterByFlowerType(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByFlowerType filter = TestOperationParametersExtensionFilterByFlowerType();

  filter.value = (filterStore.filterValue.toString().split('.').last)
      .toEnum<TestOperationParametersExtensionFilterByFlowerTypeValueEnum>(TestOperationParametersExtensionFilterByFlowerTypeValueEnum.values);
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum>(TestOperationParametersExtensionFilterByFlowerTypeOperatorEnum.values);

  return filter;
}

TestOperationParametersExtensionFilterByDate createFilterByDate(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByDate filter = TestOperationParametersExtensionFilterByDate();

  filter.value = filterStore.filterValue as DateTime;
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByDateOperatorEnum>(TestOperationParametersExtensionFilterByDateOperatorEnum.values);

  return filter;
}

TestOperationParametersExtensionFilterByGardenType createFilterByGardenType(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByGardenType filter = TestOperationParametersExtensionFilterByGardenType();

  filter.value = (filterStore.filterValue.toString().split('.').last)
      .toEnum<TestOperationParametersExtensionFilterByGardenTypeValueEnum>(TestOperationParametersExtensionFilterByGardenTypeValueEnum.values);
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByGardenTypeOperatorEnum>(TestOperationParametersExtensionFilterByGardenTypeOperatorEnum.values);

  return filter;
}

TestOperationParametersExtensionFilterByPurpose createFilterByPurpose(FilterStore filterStore) {
  TestOperationParametersExtensionFilterByPurpose filter = TestOperationParametersExtensionFilterByPurpose();

  filter.value = (filterStore.filterValue.toString().split('.').last)
      .toEnum<TestOperationParametersExtensionFilterByPurposeValueEnum>(TestOperationParametersExtensionFilterByPurposeValueEnum.values);
  filter.operator_ = filterStore.filterOperation
      .toEnum<TestOperationParametersExtensionFilterByPurposeOperatorEnum>(TestOperationParametersExtensionFilterByPurposeOperatorEnum.values);

  return filter;
}

const Map<filter_key, FilterCreator> repository_filters = {
  filter_key.Boolean: createFilterByBoolean,
  filter_key.String: createFilterByString,
  filter_key.Integer: createFilterByInteger,
  filter_key.FlowerType: createFilterByFlowerType,
  filter_key.Date: createFilterByDate,
  filter_key.GardenType: createFilterByGardenType,
  filter_key.Purpose: createFilterByPurpose,
};
