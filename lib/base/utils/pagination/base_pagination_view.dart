import 'package:community_alarm/base/utils/base_stacked_view.dart';
import 'package:community_alarm/base/utils/pagination/base_pagination_viewmodel.dart';
import 'package:flutter/widgets.dart';

/// A base view for paginated views.
///
/// [T] is the type of the ViewModel that extends BasePaginationViewModel (e.g., EkavitaListViewModel).
/// [urlEndpoint] is the endpoint for fetching paginated data.
abstract class BasePaginationView<T extends BasePaginationViewModel>
    extends BaseStackedView<T> {
  final String urlEndpoint;
  const BasePaginationView({Key? key, required this.urlEndpoint})
      : super(key: key);

  @override
  void onViewModelReady(T viewModel) {
    viewModel.addPageListener(urlEndpoint);
    super.onViewModelReady(viewModel);
  }
}
