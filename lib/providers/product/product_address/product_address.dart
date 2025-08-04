import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_address.g.dart';

@Riverpod(keepAlive: true)
class ProductAddressViewModel extends _$ProductAddressViewModel {
  @override
  Map<String, dynamic> build() {
    return {
      'address': null,
      'contactDetails': null,
      'detailAddress': null,
      'name': null,
    };
  }

  void setAddress(String address) {
    state = {...state, 'address': address};
  }

  void setContactDetails(String contactDetails) {
    state = {...state, 'contactDetails': contactDetails};
  }

  void setDetailAddress(String detailAddress) {
    state = {...state, 'detailAddress': detailAddress};
  }

  void setName(String name) {
    state = {...state, 'name': name};
  }

  bool isOk() {
    return state['address'] != null &&
        state['contactDetails'] != null &&
        state['detailAddress'] != null &&
        state['name'] != null;
  }
}
