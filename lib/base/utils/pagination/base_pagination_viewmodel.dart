import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:community_alarm/base/base.dart';

/// A base ViewModel for paginated views.
///
/// [T] is the type of the data model (e.g., EkavitaListResult).
/// It's not the list of items, but the type of the items in the list.
/// Example: EkavitaListResult is the type of the items in the EkavitaList.
///
/// Method [fetchPaginatedData] should be implemented by the child class.
abstract class BasePaginationViewModel<T> extends BaseAppViewModel {
  /// The number of items to fetch per page.
  int pageSize = 30;

  /// The controller for managing pagination of the list.
  final PagingController<int, T> _pagingController =
      PagingController(firstPageKey: 1);
  PagingController<int, T> get pagingController => _pagingController;

  /// Adds a listener that fetches a new page of items when requested.
  void addPageListener(String endpoint) {
    _pagingController.addPageRequestListener((pageKey) {
      fetchPaginatedData(pageKey, endpoint);
    });
  }

  /// Fetches paginated data from the repository.
  /// This method should be implemented by the child class.
  Future<void> fetchPaginatedData(int pageKey, String endpoint);

  /// Handles the response from the repository.
  /// This method should be called by the child class after fetching data.
  void handlePaginatedResponse(
      int pageKey, List<T>? newItems, bool isLastPage) {
    if (isLastPage) {
      _pagingController.appendLastPage(newItems ?? []);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(newItems ?? [], nextPageKey);
    }
  }

  /// Handles errors during pagination.
  ///
  /// [error] is the error message to display.
  void handlePaginationError(String error) {
    _pagingController.error = error;
  }

  @override
  void dispose() {
    if (_pagingController.hasListeners) {
      _pagingController.dispose();
    }
    super.dispose();
  }
}
