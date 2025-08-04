import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/products/product_detil_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCellView extends StatelessWidget {
  final ProductCellModel product;

  const ProductCellView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ProductDetilViewPage(id: product.productId!)));

        // Navigator.pushNamed(context, 'productDetail', arguments: {
        //   'id': product.productId,
        // });
      },
      child: Container(
        decoration: BoxDecoration(
          color: COLOR.hexColor('#1c182d'),
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图片部分
            AspectRatio(
              aspectRatio: 173 / 230, // 正方形图片
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8)),
                child: ImageView(
                  src: product.coverImg ?? '',
                ),
              ),
            ),
            // 标题部分
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                product.title ?? '',
                style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Row(
              children: [
                const SizedBox(
                  width: 8,
                ),
                Text(
                  '金币',
                  style: TextStyle(
                    color: COLOR.hexColor('#eb29c6'),
                    fontSize: 10.sp,
                  ),
                ),
                SizedBox(
                  width: 4.w,
                ),
                Text(
                  product.price?.toString() ?? '',
                  style: TextStyle(
                    color: COLOR.hexColor('#eb29c6'),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  '${product.buyNum}人已购买',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color.fromRGBO(255, 255, 255, 0.6),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 13,
            )
          ],
        ),
      ),
    );
  }
}
