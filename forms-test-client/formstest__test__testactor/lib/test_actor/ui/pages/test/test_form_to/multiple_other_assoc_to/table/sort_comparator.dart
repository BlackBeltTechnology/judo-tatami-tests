//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class TestTestFormTOMultipleOtherAssocTOTablePageStoreSortComparator {
  static Comparator getMultipleOtherAssocTOSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.attributeeeeee == null && b.attributeeeeee == null) {
            return 0;
          } else if (a.attributeeeeee == null) {
            return 1;
          } else if (b.attributeeeeee == null) {
            return -1;
          } else {
            return a.attributeeeeee.compareTo(b.attributeeeeee);
          }
        };
      } else {
        return (a, b) {
          if (a.attributeeeeee == null && b.attributeeeeee == null) {
            return 0;
          } else if (a.attributeeeeee == null) {
            return -1;
          } else if (b.attributeeeeee == null) {
            return 1;
          } else {
            return b.attributeeeeee.compareTo(a.attributeeeeee);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.integeeeeer == null && b.integeeeeer == null) {
            return 0;
          } else if (a.integeeeeer == null) {
            return 1;
          } else if (b.integeeeeer == null) {
            return -1;
          } else {
            return a.integeeeeer.compareTo(b.integeeeeer);
          }
        };
      } else {
        return (a, b) {
          if (a.integeeeeer == null && b.integeeeeer == null) {
            return 0;
          } else if (a.integeeeeer == null) {
            return -1;
          } else if (b.integeeeeer == null) {
            return 1;
          } else {
            return b.integeeeeer.compareTo(a.integeeeeer);
          }
        };
      }
    }
  }
}
