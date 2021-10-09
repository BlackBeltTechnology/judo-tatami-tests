
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.window.decorate.operation_input;

class WindowDecorateOperationInputPageStoreSortComparator {
        static Comparator getFruitsSortComparator(int columnIndex, bool asc) {
                    if (columnIndex == 0) {
                        if (asc) {
                            return (a, b) {
                                if (a.type == null && b.type == null) {
                                    return 0;
                                } else if (a.type == null) {
                                    return 1;
                                } else if (b.type == null) {
                                    return -1;
                                } else {
                                    return a.type.compareTo(b.type);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.type == null && b.type == null) {
                                    return 0;
                                } else if (a.type == null) {
                                    return -1;
                                } else if (b.type == null) {
                                    return 1;
                                } else {
                                    return b.type.compareTo(a.type);
                                }
                            };
                        }
                    }
                    if (columnIndex == 1) {
                        if (asc) {
                            return (a, b) {
                                if (a.quantity == null && b.quantity == null) {
                                    return 0;
                                } else if (a.quantity == null) {
                                    return 1;
                                } else if (b.quantity == null) {
                                    return -1;
                                } else {
                                    return a.quantity.compareTo(b.quantity);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.quantity == null && b.quantity == null) {
                                    return 0;
                                } else if (a.quantity == null) {
                                    return -1;
                                } else if (b.quantity == null) {
                                    return 1;
                                } else {
                                    return b.quantity.compareTo(a.quantity);
                                }
                            };
                        }
                    }
        }
}
