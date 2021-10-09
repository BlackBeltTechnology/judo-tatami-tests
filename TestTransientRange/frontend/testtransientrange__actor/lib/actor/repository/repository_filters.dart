//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'repository_filters.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_filters.dart.hbs
// Application: TestTransientRange::Actor

part of actor.repository;

typedef FilterCreator = dynamic Function(FilterStore filterStore);

    enum filter_key {
            Integer,
            String,
    }

        TestTransientRangeExtensionFilterByInteger createFilterByInteger(FilterStore filterStore) {
            TestTransientRangeExtensionFilterByInteger filter = TestTransientRangeExtensionFilterByInteger();



                    filter.value = filterStore.filterValue as int;
                    filter.operator_ = filterStore.filterOperation.toEnum<TestTransientRangeExtensionFilterByIntegerOperatorEnum>(TestTransientRangeExtensionFilterByIntegerOperatorEnum.values);

            return filter;
        }
        TestTransientRangeExtensionFilterByString createFilterByString(FilterStore filterStore) {
            TestTransientRangeExtensionFilterByString filter = TestTransientRangeExtensionFilterByString();

                if (filterStore.filterOperation == 'contain') {
                    filter.value = '%' + (filterStore.filterValue ?? '') + '%';
                    filter.operator_ = TestTransientRangeExtensionFilterByStringOperatorEnum.like;
                } else if (filterStore.filterOperation == 'beginWith') {
                    filter.value = (filterStore.filterValue ?? '') + '%';
                    filter.operator_ = TestTransientRangeExtensionFilterByStringOperatorEnum.like;
                } else {
                    filter.value = filterStore.filterValue as String;
                    filter.operator_ = filterStore.filterOperation.toEnum<TestTransientRangeExtensionFilterByStringOperatorEnum>(TestTransientRangeExtensionFilterByStringOperatorEnum.values);
                }



            return filter;
        }

    const Map<filter_key, FilterCreator> repository_filters = {
            filter_key.Integer: createFilterByInteger,
            filter_key.String: createFilterByString,
    };

