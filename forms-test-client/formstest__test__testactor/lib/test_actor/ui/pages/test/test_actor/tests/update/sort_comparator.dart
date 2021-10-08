//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.update;

class TestTestActorTestsUpdatePageStoreSortComparator {
  static Comparator getMultipleOthersSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.attr1 == null && b.attr1 == null) {
            return 0;
          } else if (a.attr1 == null) {
            return 1;
          } else if (b.attr1 == null) {
            return -1;
          } else {
            return a.attr1.compareTo(b.attr1);
          }
        };
      } else {
        return (a, b) {
          if (a.attr1 == null && b.attr1 == null) {
            return 0;
          } else if (a.attr1 == null) {
            return -1;
          } else if (b.attr1 == null) {
            return 1;
          } else {
            return b.attr1.compareTo(a.attr1);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.attr2 == null && b.attr2 == null) {
            return 0;
          } else if (a.attr2 == null) {
            return 1;
          } else if (b.attr2 == null) {
            return -1;
          } else {
            return a.attr2.compareTo(b.attr2);
          }
        };
      } else {
        return (a, b) {
          if (a.attr2 == null && b.attr2 == null) {
            return 0;
          } else if (a.attr2 == null) {
            return -1;
          } else if (b.attr2 == null) {
            return 1;
          } else {
            return b.attr2.compareTo(a.attr2);
          }
        };
      }
    }
  }

  static Comparator getOneOtherSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.attr1 == null && b.attr1 == null) {
            return 0;
          } else if (a.attr1 == null) {
            return 1;
          } else if (b.attr1 == null) {
            return -1;
          } else {
            return a.attr1.compareTo(b.attr1);
          }
        };
      } else {
        return (a, b) {
          if (a.attr1 == null && b.attr1 == null) {
            return 0;
          } else if (a.attr1 == null) {
            return -1;
          } else if (b.attr1 == null) {
            return 1;
          } else {
            return b.attr1.compareTo(a.attr1);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.attr2 == null && b.attr2 == null) {
            return 0;
          } else if (a.attr2 == null) {
            return 1;
          } else if (b.attr2 == null) {
            return -1;
          } else {
            return a.attr2.compareTo(b.attr2);
          }
        };
      } else {
        return (a, b) {
          if (a.attr2 == null && b.attr2 == null) {
            return 0;
          } else if (a.attr2 == null) {
            return -1;
          } else if (b.attr2 == null) {
            return 1;
          } else {
            return b.attr2.compareTo(a.attr2);
          }
        };
      }
    }
  }
}
