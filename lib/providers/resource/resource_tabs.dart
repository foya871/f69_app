import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'resource_tabs.g.dart';

// 资源下载和成人游戏按照现有设计图做

// 有小标题分类

// 原味内衣 去掉分类

@riverpod
List<String> resourceTabs(ResourceTabsRef ref) {
  return [
    "社区",
    "成人游戏",
    "资源下载",
    "原味内衣",
  ];
}
