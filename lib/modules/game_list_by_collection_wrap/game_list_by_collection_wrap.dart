import 'package:f69_app/providers/game/collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../game_collections/game_collections.dart';
import '../game_list_by_collection/game_list_by_collection.dart';

class GameListByCollectionWrapView extends ConsumerStatefulWidget {
  const GameListByCollectionWrapView({super.key});

  @override
  ConsumerState<GameListByCollectionWrapView> createState() =>
      _GameListByCollectionWrapViewState();
}

class _GameListByCollectionWrapViewState
    extends ConsumerState<GameListByCollectionWrapView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final collectionIdVM = ref.watch(gameCollectionIdVMProvider);

    return Column(
      children: [
        Container(
          height: 1.h,
          width: double.infinity,
          color: const Color.fromRGBO(255, 255, 255, .1),
        ),
        SizedBox(height: 11.h, width: double.infinity),
        const GameCollectionsView(),
        SizedBox(height: 11.h, width: double.infinity),
        collectionIdVM == 0
            ? const SizedBox()
            : const Expanded(child: GameListByCollectionView())
      ],
    );
  }
}
