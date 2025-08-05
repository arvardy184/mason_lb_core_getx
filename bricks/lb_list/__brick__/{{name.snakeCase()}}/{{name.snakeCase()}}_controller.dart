import 'package:dio/dio.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:{{package.snakeCase()}}/data/remote/api_service.dart';
import 'package:{{package.snakeCase()}}/utils/helper/controller/base_controller.dart';
import 'package:{{package.snakeCase()}}/utils/helper/error_helper.dart';

class {{name.pascalCase()}}Controller extends BaseListController<T> {
  String tag = '{{name.pascalCase()}}::->';

  @override
  void onInit() {
    // getCache();

    refreshPage();
    super.onInit();
  }

  @override
  void onClose() {
    cancelToken.cancel();
    super.onClose();
  }

  @override
  Future<IndicatorResult> onLoadData() async {
    cancelToken.cancel();
    cancelToken = CancelToken();

    if (isRefreshing) loadingState();

    try {
      ApiClient? apiClient = await createApiClient();

      if (apiClient == null) {
        if (isRefreshing) emptyState();
        return IndicatorResult.fail;
      }

      final result = await apiClient.fetchData(cancelToken: cancelToken);

      if (page == 1) {
        value = result.data;
      } else {
        value?.addAll(result.data ?? []);
      }

      hasNextPage = !((result.data?.length ?? 0) < (perPage));

      if (page == 1) {
        return saveCacheAndFinish();
      }
      return finishLoadData();
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return IndicatorResult.fail;
      ErrorHelper.handleError(e);
      errorState(e.toString());
      return IndicatorResult.fail;
    }
  }
}