import 'package:easy_refresh/easy_refresh.dart';
import 'package:{{package.snakeCase()}}/data/remote/api_service.dart';
import 'package:{{package.snakeCase()}}/utils/helper/controller/base_controller.dart';
import 'package:{{package.snakeCase()}}/utils/helper/error_helper.dart';

class {{name.pascalCase()}}Controller extends BaseObjectController<T> {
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
    if (isRefreshing) loadingState();

    try {
      ApiClient? apiClient = await createApiClient();

      if (apiClient == null) {
        if (isRefreshing) emptyState();
        return IndicatorResult.fail;
      }

      value = await apiClient.fetchData(cancelToken: cancelToken).then((value) => value.data);

      return saveCacheAndFinish();
    } catch (e) {
      ErrorHelper.handleError(e);
      errorState(e.toString());
      return IndicatorResult.fail;
    }
  }
}