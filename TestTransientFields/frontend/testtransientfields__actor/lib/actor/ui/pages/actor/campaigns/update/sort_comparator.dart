//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.campaigns.update;

class ActorCampaignsUpdatePageStoreSortComparator {
  static Comparator getConfirmationRequestsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.effectiveDate == null && b.effectiveDate == null) {
            return 0;
          } else if (a.effectiveDate == null) {
            return 1;
          } else if (b.effectiveDate == null) {
            return -1;
          } else {
            return a.effectiveDate.compareTo(b.effectiveDate);
          }
        };
      } else {
        return (a, b) {
          if (a.effectiveDate == null && b.effectiveDate == null) {
            return 0;
          } else if (a.effectiveDate == null) {
            return -1;
          } else if (b.effectiveDate == null) {
            return 1;
          } else {
            return b.effectiveDate.compareTo(a.effectiveDate);
          }
        };
      }
    }
  }

  static Comparator getFutureRequestsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.effectiveDate == null && b.effectiveDate == null) {
            return 0;
          } else if (a.effectiveDate == null) {
            return 1;
          } else if (b.effectiveDate == null) {
            return -1;
          } else {
            return a.effectiveDate.compareTo(b.effectiveDate);
          }
        };
      } else {
        return (a, b) {
          if (a.effectiveDate == null && b.effectiveDate == null) {
            return 0;
          } else if (a.effectiveDate == null) {
            return -1;
          } else if (b.effectiveDate == null) {
            return 1;
          } else {
            return b.effectiveDate.compareTo(a.effectiveDate);
          }
        };
      }
    }
  }

  static Comparator getMessagesSortComparator(int columnIndex, bool asc) {}
  static Comparator getMessageSortComparator(int columnIndex, bool asc) {}
}
