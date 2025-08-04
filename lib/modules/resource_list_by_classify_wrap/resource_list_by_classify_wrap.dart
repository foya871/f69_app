import 'package:f69_app/providers/resource/classify_list/classify_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resource_classifys/resource_classifys.dart';
import '../resource_list_by_classify/resource_list_by_classify.dart';

class ResourceListByClassifyWrapView extends ConsumerStatefulWidget {
  const ResourceListByClassifyWrapView({super.key});

  @override
  ConsumerState<ResourceListByClassifyWrapView> createState() =>
      _ResourceListByClassifyWrapViewState();
}

class _ResourceListByClassifyWrapViewState
    extends ConsumerState<ResourceListByClassifyWrapView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final classifyIdVM = ref.watch(resourceClassifyIdVMProvider);
    return Column(
      children: [
        Container(
          height: 1.h,
          width: double.infinity,
          color: const Color.fromRGBO(255, 255, 255, .1),
        ),
        SizedBox(height: 11.h, width: double.infinity),
        const ResourceClassifysView(),
        SizedBox(height: 11.h, width: double.infinity),
        classifyIdVM == 0
            ? const SizedBox()
            : const Expanded(child: ResourceListByClassifyView())
      ],
    );
  }
}
