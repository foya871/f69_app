import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/providers/resource/repository.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ResourceFeedView extends ConsumerStatefulWidget {
  const ResourceFeedView({super.key, required this.resourceId});

  final int resourceId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceFeedViewState();
}

class _ResourceFeedViewState extends ConsumerState<ResourceFeedView> {
  final allReasons = [
    '下载链接已失效',
    '提取码错误',
    '下载后资源不可用',
  ];

  int _reason = 4;

  final TextEditingController _otherReasonController = TextEditingController();

  String content = '';

  @override
  void initState() {
    super.initState();
    _otherReasonController.addListener(() {
      content = _otherReasonController.text;
      setState(() {});
    });
    // ref.read(resourceFeedViewModelProvider.notifier).getFeed(widget.resourceId);
  }

  Future<void> _save() async {
    SmartDialog.showLoading(msg: '提交中...');
    try {
      ref.read(resourceRepositoryProvider).fetchResourceFeedback(
          widget.resourceId, content, content.isEmpty ? _reason : 4);
      SmartDialog.dismiss();
      SmartDialog.showToast('提交成功', alignment: Alignment.center);
    } catch (e) {
      SmartDialog.showToast('提交失败');
    }
  }

  Widget _buildSaveButton() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              _save();
            },
            child: Container(
              decoration: BoxDecoration(
                color: COLOR.hexColor('#eb29c6'),
                borderRadius: BorderRadius.all(
                  Radius.circular(24.w),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Center(
                  child: Text(
                    '提交',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: COLOR.hexColor('#ffffff'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReasonItem(String reason) {
    final assets = _reason == allReasons.indexOf(reason)
        ? AppImagePath.images_resource_feed_1
        : AppImagePath.images_resource_feed_0;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _reason = allReasons.indexOf(reason);
              });
            },
            child: Row(
              children: [
                Expanded(
                    child: Text(reason,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                        ))),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Image.asset(assets),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 1,
          width: double.infinity,
          child: Container(
            decoration: const BoxDecoration(
              color: Color.fromRGBO(255, 255, 255, 0.1),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildOtherReason() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.hexColor('#1c182d'),
        borderRadius: BorderRadius.all(
          Radius.circular(8.w),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          maxLines: 6, // 设置多行
          maxLength: 200,
          controller: _otherReasonController,
          style: TextStyle(
            fontSize: 13.sp,
            color: const Color.fromRGBO(255, 255, 255, 1),
          ),
          decoration: InputDecoration(
            hintText: '',
            counterText: '${content.length}/200',
            counterStyle: TextStyle(
              fontSize: 13.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            hintStyle: TextStyle(
              fontSize: 14.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final children =
        allReasons.map((reason) => _buildReasonItem(reason)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('资源反馈'),
      ),
      body: Container(
        decoration: BoxDecoration(
          // color: COLOR.hexColor('#1c182d'),
          borderRadius: BorderRadius.all(
            Radius.circular(8.w),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    ...children,
                    const SizedBox(
                      height: 20,
                    ),
                    const Row(
                      children: [
                        Text(
                          '其它反馈',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildOtherReason(),
                  ],
                ),
              ),
              SizedBox(
                height: 80.w,
              ),
              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }
}
