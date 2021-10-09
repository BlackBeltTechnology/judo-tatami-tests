
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.employee.contract_for_action.view;

class EmployeeContractForActionViewPageStoreSortComparator {
        static Comparator getPartnersSortComparator(int columnIndex, bool asc) {
                    if (columnIndex == 0) {
                        if (asc) {
                            return (a, b) {
                                if (a.name == null && b.name == null) {
                                    return 0;
                                } else if (a.name == null) {
                                    return 1;
                                } else if (b.name == null) {
                                    return -1;
                                } else {
                                    return a.name.compareTo(b.name);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.name == null && b.name == null) {
                                    return 0;
                                } else if (a.name == null) {
                                    return -1;
                                } else if (b.name == null) {
                                    return 1;
                                } else {
                                    return b.name.compareTo(a.name);
                                }
                            };
                        }
                    }
        }
        static Comparator getContractAggregationSortComparator(int columnIndex, bool asc) {
                    if (columnIndex == 0) {
                        if (asc) {
                            return (a, b) {
                                if (a.topic == null && b.topic == null) {
                                    return 0;
                                } else if (a.topic == null) {
                                    return 1;
                                } else if (b.topic == null) {
                                    return -1;
                                } else {
                                    return a.topic.compareTo(b.topic);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.topic == null && b.topic == null) {
                                    return 0;
                                } else if (a.topic == null) {
                                    return -1;
                                } else if (b.topic == null) {
                                    return 1;
                                } else {
                                    return b.topic.compareTo(a.topic);
                                }
                            };
                        }
                    }
        }
}
