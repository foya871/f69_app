import 'package:f69_app/repositories/game.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final gameRepositoryProvider = Provider<GamesRepository>((ref) {
  return GamesRepositoryImpl();
});
