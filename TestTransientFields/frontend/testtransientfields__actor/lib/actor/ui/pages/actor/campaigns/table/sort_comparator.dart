//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.campaigns.table;

class ActorCampaignsTablePageStoreSortComparator {
  static Comparator getCampaignsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.startDate == null && b.startDate == null) {
            return 0;
          } else if (a.startDate == null) {
            return 1;
          } else if (b.startDate == null) {
            return -1;
          } else {
            return a.startDate.compareTo(b.startDate);
          }
        };
      } else {
        return (a, b) {
          if (a.startDate == null && b.startDate == null) {
            return 0;
          } else if (a.startDate == null) {
            return -1;
          } else if (b.startDate == null) {
            return 1;
          } else {
            return b.startDate.compareTo(a.startDate);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.finishDate == null && b.finishDate == null) {
            return 0;
          } else if (a.finishDate == null) {
            return 1;
          } else if (b.finishDate == null) {
            return -1;
          } else {
            return a.finishDate.compareTo(b.finishDate);
          }
        };
      } else {
        return (a, b) {
          if (a.finishDate == null && b.finishDate == null) {
            return 0;
          } else if (a.finishDate == null) {
            return -1;
          } else if (b.finishDate == null) {
            return 1;
          } else {
            return b.finishDate.compareTo(a.finishDate);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.title == null && b.title == null) {
            return 0;
          } else if (a.title == null) {
            return 1;
          } else if (b.title == null) {
            return -1;
          } else {
            return a.title.compareTo(b.title);
          }
        };
      } else {
        return (a, b) {
          if (a.title == null && b.title == null) {
            return 0;
          } else if (a.title == null) {
            return -1;
          } else if (b.title == null) {
            return 1;
          } else {
            return b.title.compareTo(a.title);
          }
        };
      }
    }
  }
}
