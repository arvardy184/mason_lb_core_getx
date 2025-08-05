import '{{name.snakeCase()}}_controller.dart';
import 'package:{{package.snakeCase()}}/utils/widget/classical_refresh.dart';
import 'package:{{package.snakeCase()}}/utils/widget/state_handle_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class {{name.pascalCase()}}Page extends GetView<{{name.pascalCase()}}Controller> {
  static const String route = '/{{name.pathCase()}}';

  const {{name.pascalCase()}}Page({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: StateHandleWidget(
      controller: controller,
      onErrorPressed: controller.refreshPage,
      onEmptyPressed: controller.refreshPage,
      onSuccess: (state) => ClassicalRefresh(
        onRefresh: controller.refreshPage,
        onLoad: controller.loadNextPage,
        canLoadMore: controller.hasNextPage,
        child: ListView.builder(
          itemCount: state!.length,
          itemBuilder: (context, index) {
            final item = state[index];

            return ListTile();
          },
        ),
      ),
    ),
  );
}