import 'package:f69_app/models/resource_classify_model/resource_classify_model.dart';
import 'package:f69_app/providers/resource/classify_list/classify_list.dart';
import 'package:f69_app/providers/resource/list/list.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class _ResourceClassifyCellView extends ConsumerStatefulWidget {
  const _ResourceClassifyCellView({required this.classify});

  final ResourceClassifyModel classify;

  @override
  ConsumerState<_ResourceClassifyCellView> createState() =>
      _ResourceClassifyCellViewState();
}

class _ResourceClassifyCellViewState
    extends ConsumerState<_ResourceClassifyCellView> {
  void _onTapResourceClassify(ResourceClassifyModel classify) {
    ref
        .read(resourceClassifyIdVMProvider.notifier)
        .init(classify.classifyId ?? 0);

    ref
        .read(resourceListByClassifyIdVMProvider.notifier)
        .init(classify.classifyId ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final classifyIdVM = ref.watch(resourceClassifyIdVMProvider);

    final active = classifyIdVM == widget.classify.classifyId;

    final color =
        active ? COLOR.hexColor('#eb29c6') : COLOR.hexColor('#999999');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GestureDetector(
        onTap: () {
          _onTapResourceClassify(widget.classify);
        },
        child: Text(
          widget.classify.classifyTitle ?? '',
          style: TextStyle(
              color: color, fontSize: 15, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}

class ResourceClassifysView extends ConsumerStatefulWidget {
  const ResourceClassifysView({super.key});

  @override
  ConsumerState<ResourceClassifysView> createState() =>
      _ResourceClassifysViewState();
}

class _ResourceClassifysViewState extends ConsumerState<ResourceClassifysView> {
  @override
  void initState() {
    super.initState();
    initResourceClassifys();
  }

  void initResourceClassifys() {
    ref.read(resourceClassifyListViewModelProvider.notifier).init();
  }

  Widget _buildResourceClassify(ResourceClassifyModel classify, bool isLast) {
    return Row(
      children: [
        const SizedBox(width: 10),
        _ResourceClassifyCellView(classify: classify),
        if (!isLast) const SizedBox(width: 10),
        if (!isLast)
          Container(width: 1, height: 10, color: COLOR.hexColor('#eeeeee')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = ref.watch(resourceClassifyListViewModelProvider);

    final length = list.length;

    final children = list
        .asMap()
        .map((index, value) =>
            MapEntry(index, _buildResourceClassify(value, index == length - 1)))
        .values
        .toList();

    return list.isEmpty
        ? const SizedBox.shrink()
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...children,
              ],
            ),
          );
  }
}
