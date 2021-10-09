
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.windows.table;

class ActorWindowsTablePageStoreSortComparator {
        static Comparator getWindowsSortComparator(int columnIndex, bool asc) {
                    if (columnIndex == 0) {
                        if (asc) {
                            return (a, b) {
                                if (a.city == null && b.city == null) {
                                    return 0;
                                } else if (a.city == null) {
                                    return 1;
                                } else if (b.city == null) {
                                    return -1;
                                } else {
                                    return a.city.compareTo(b.city);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.city == null && b.city == null) {
                                    return 0;
                                } else if (a.city == null) {
                                    return -1;
                                } else if (b.city == null) {
                                    return 1;
                                } else {
                                    return b.city.compareTo(a.city);
                                }
                            };
                        }
                    }
                    if (columnIndex == 1) {
                        if (asc) {
                            return (a, b) {
                                if (a.sum == null && b.sum == null) {
                                    return 0;
                                } else if (a.sum == null) {
                                    return 1;
                                } else if (b.sum == null) {
                                    return -1;
                                } else {
                                    return a.sum.compareTo(b.sum);
                                }
                            };
                        } else {
                            return (a, b) {
                                if (a.sum == null && b.sum == null) {
                                    return 0;
                                } else if (a.sum == null) {
                                    return -1;
                                } else if (b.sum == null) {
                                    return 1;
                                } else {
                                    return b.sum.compareTo(a.sum);
                                }
                            };
                        }
                    }
        }
}
