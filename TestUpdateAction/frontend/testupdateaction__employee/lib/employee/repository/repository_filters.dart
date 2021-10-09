//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

    enum filter_key {
            String,
    }

        TestUpdateActionExtensionFilterByString createFilterByString(FilterStore filterStore) {
            TestUpdateActionExtensionFilterByString filter = TestUpdateActionExtensionFilterByString();

                if (filterStore.filterOperation == 'contain') {
                    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
                    filter.operator_ = TestUpdateActionExtensionFilterByStringOperatorEnum.like;
                } else if (filterStore.filterOperation == 'beginWith') {
                    filter.value = (filterStore.filterValue ?? '') + '%';
                    filter.operator_ = TestUpdateActionExtensionFilterByStringOperatorEnum.like;
                } else {
                    filter.value = filterStore.filterValue as String;
                    filter.operator_ = filterStore.filterOperation.toEnum<TestUpdateActionExtensionFilterByStringOperatorEnum>(TestUpdateActionExtensionFilterByStringOperatorEnum.values);
                }



            return filter;
        }

    const Map<filter_key, FilterCreator> repository_filters = {
            filter_key.String: createFilterByString,
    };

