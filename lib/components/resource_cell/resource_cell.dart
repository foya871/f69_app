import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/models/resource_cell_model/resource_cell_model.dart';
import 'package:f69_app/views/resource/resource_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceCellView extends StatelessWidget {
  const ResourceCellView({super.key, required this.resource});

  final ResourceCellModel resource;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ResourceDetailViewPage(id: resource.resourceId!)));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 162 / 90, // 正方形图片
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              child: Stack(alignment: Alignment.center, children: [
                Positioned.fill(
                  child: ImageView(
                    src: resource.coverImg ?? '',
                  ),
                ),
                if (resource.isUnlock ?? false)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(8)),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 0),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                        ),
                        child: Text(
                          '已解锁',
                          style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 5, right: 5, top: 8, bottom: 0),
            child: Text(
              resource.title ?? '',
              style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
