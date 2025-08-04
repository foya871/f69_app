import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/providers/product/product_address/product_address.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class AddressEdit extends ConsumerStatefulWidget {
  const AddressEdit({
    super.key,
    required this.tag,
  });

  final String tag;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddressEditState();
}

class _AddressEditState extends ConsumerState<AddressEdit> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _detailAddressController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    final address = ref.read(productAddressViewModelProvider);
    _nameController.text = address['name'] ?? '';
    _phoneController.text = address['contactDetails'] ?? '';
    _addressController.text = address['address'] ?? '';
    _detailAddressController.text = address['detailAddress'] ?? '';

    _nameController.addListener(() {
      ref
          .read(productAddressViewModelProvider.notifier)
          .setName(_nameController.text);
    });
    _phoneController.addListener(() {
      ref
          .read(productAddressViewModelProvider.notifier)
          .setContactDetails(_phoneController.text);
    });
    _addressController.addListener(() {
      ref
          .read(productAddressViewModelProvider.notifier)
          .setAddress(_addressController.text);
    });
    _detailAddressController.addListener(() {
      ref
          .read(productAddressViewModelProvider.notifier)
          .setDetailAddress(_detailAddressController.text);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _detailAddressController.dispose();
    super.dispose();
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('填写地址'),
      backgroundColor: COLOR.hexColor('#110e1f'),
      iconTheme: IconThemeData(color: COLOR.hexColor('#fff')),
      leading: UnconstrainedBox(
        child: SizedBox(
          width: 9.w,
          height: 16.w,
          child: GestureDetector(
            onTap: () {
              SmartDialog.dismiss(tag: widget.tag);
            },
            child: Image.asset(
              AppImagePath.images_icons_ic_arrow_2_left,
              width: 9.w,
              height: 16.w,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextStyle(Widget child) {
    return Expanded(
        child: Container(
      decoration: BoxDecoration(
        color: COLOR.hexColor('#29233b'),
        borderRadius: BorderRadius.all(
          Radius.circular(8.w),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
        child: child,
      ),
    ));
  }

  Widget _buildNameTextField() {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: const Text('姓名'),
        ),
        SizedBox(
          width: 5.w,
        ),
        _buildTextStyle(TextField(
          controller: _nameController,
          style: TextStyle(
            fontSize: 13.sp,
            color: COLOR.hexColor('#ffffff'),
          ),
          decoration: InputDecoration(
            hintText: '请输入收货人姓名',
            hintStyle: TextStyle(
              fontSize: 13.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            border: InputBorder.none,
          ),
        )),
      ],
    );
  }

  Widget _buildPhoneTextField() {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: const Text('手机号码'),
        ),
        SizedBox(
          width: 5.w,
        ),
        _buildTextStyle(TextField(
          controller: _phoneController,
          style: TextStyle(
            fontSize: 13.sp,
            color: COLOR.hexColor('#ffffff'),
          ),
          decoration: InputDecoration(
            hintText: '请输入手机号码',
            hintStyle: TextStyle(
              fontSize: 13.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            border: InputBorder.none,
          ),
        )),
      ],
    );
  }

  Widget _buildAddressTextField() {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: const Text('省市地区'),
        ),
        SizedBox(
          width: 5.w,
        ),
        _buildTextStyle(TextField(
          controller: _addressController,
          style: TextStyle(
            fontSize: 13.sp,
            color: COLOR.hexColor('#ffffff'),
          ),
          decoration: InputDecoration(
            hintText: '请输入省市地区',
            hintStyle: TextStyle(
              fontSize: 13.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            border: InputBorder.none,
          ),
        )),
      ],
    );
  }

  Widget _buildDetailAddressTextField() {
    return Row(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80.w,
          child: const Text('详细地址'),
        ),
        SizedBox(
          width: 5.w,
        ),
        _buildTextStyle(TextField(
          controller: _detailAddressController,
          maxLines: 6,
          style: TextStyle(
            fontSize: 13.sp,
            color: COLOR.hexColor('#ffffff'),
          ),
          decoration: InputDecoration(
            hintText: '请输入详细地址',
            hintStyle: TextStyle(
              fontSize: 13.sp,
              color: const Color.fromRGBO(255, 255, 255, .6),
            ),
            border: InputBorder.none,
          ),
        )),
      ],
    );
  }

  Widget _buildSaveButton() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              SmartDialog.dismiss(tag: widget.tag);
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
                    '确定',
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

  @override
  Widget build(BuildContext context) {
    // final address = ref.watch(productAddressViewModelProvider);

    return Scaffold(
      appBar: _buildAppBar(),
      body: Container(
        decoration: BoxDecoration(
          color: COLOR.hexColor('#1c182d'),
          borderRadius: BorderRadius.all(
            Radius.circular(8.w),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _buildNameTextField(),
              SizedBox(
                height: 10.w,
              ),
              _buildPhoneTextField(),
              SizedBox(
                height: 10.w,
              ),
              _buildAddressTextField(),
              SizedBox(
                height: 10.w,
              ),
              _buildDetailAddressTextField(),
              Expanded(child: Container()),
              _buildSaveButton(),
              SizedBox(
                height: 80.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
