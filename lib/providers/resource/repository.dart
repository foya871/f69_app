import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:f69_app/repositories/resource.dart';

final resourceRepositoryProvider = Provider<ResourceRepository>((ref) {
  return ResourceRepositoryImpl();
});
