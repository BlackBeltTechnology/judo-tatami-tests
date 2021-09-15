//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.table;

class TestTestActorTestsTablePageStoreSortComparator {
  static Comparator getTestsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.dateAttribute == null && b.dateAttribute == null) {
            return 0;
          } else if (a.dateAttribute == null) {
            return 1;
          } else if (b.dateAttribute == null) {
            return -1;
          } else {
            return a.dateAttribute.compareTo(b.dateAttribute);
          }
        };
      } else {
        return (a, b) {
          if (a.dateAttribute == null && b.dateAttribute == null) {
            return 0;
          } else if (a.dateAttribute == null) {
            return -1;
          } else if (b.dateAttribute == null) {
            return 1;
          } else {
            return b.dateAttribute.compareTo(a.dateAttribute);
          }
        };
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) {
          if (a.integerAttribute == null && b.integerAttribute == null) {
            return 0;
          } else if (a.integerAttribute == null) {
            return 1;
          } else if (b.integerAttribute == null) {
            return -1;
          } else {
            return a.integerAttribute.compareTo(b.integerAttribute);
          }
        };
      } else {
        return (a, b) {
          if (a.integerAttribute == null && b.integerAttribute == null) {
            return 0;
          } else if (a.integerAttribute == null) {
            return -1;
          } else if (b.integerAttribute == null) {
            return 1;
          } else {
            return b.integerAttribute.compareTo(a.integerAttribute);
          }
        };
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) {
          if (a.stringAttribute == null && b.stringAttribute == null) {
            return 0;
          } else if (a.stringAttribute == null) {
            return 1;
          } else if (b.stringAttribute == null) {
            return -1;
          } else {
            return a.stringAttribute.compareTo(b.stringAttribute);
          }
        };
      } else {
        return (a, b) {
          if (a.stringAttribute == null && b.stringAttribute == null) {
            return 0;
          } else if (a.stringAttribute == null) {
            return -1;
          } else if (b.stringAttribute == null) {
            return 1;
          } else {
            return b.stringAttribute.compareTo(a.stringAttribute);
          }
        };
      }
    }
    if (columnIndex == 5) {
      if (asc) {
        return (a, b) {
          if (a.textAttribute == null && b.textAttribute == null) {
            return 0;
          } else if (a.textAttribute == null) {
            return 1;
          } else if (b.textAttribute == null) {
            return -1;
          } else {
            return a.textAttribute.compareTo(b.textAttribute);
          }
        };
      } else {
        return (a, b) {
          if (a.textAttribute == null && b.textAttribute == null) {
            return 0;
          } else if (a.textAttribute == null) {
            return -1;
          } else if (b.textAttribute == null) {
            return 1;
          } else {
            return b.textAttribute.compareTo(a.textAttribute);
          }
        };
      }
    }
    if (columnIndex == 6) {
      if (asc) {
        return (a, b) {
          if (a.timestampAttribute == null && b.timestampAttribute == null) {
            return 0;
          } else if (a.timestampAttribute == null) {
            return 1;
          } else if (b.timestampAttribute == null) {
            return -1;
          } else {
            return a.timestampAttribute.compareTo(b.timestampAttribute);
          }
        };
      } else {
        return (a, b) {
          if (a.timestampAttribute == null && b.timestampAttribute == null) {
            return 0;
          } else if (a.timestampAttribute == null) {
            return -1;
          } else if (b.timestampAttribute == null) {
            return 1;
          } else {
            return b.timestampAttribute.compareTo(a.timestampAttribute);
          }
        };
      }
    }
  }
}
