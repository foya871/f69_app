import 'package:f69_app/models/game_collection_model/game_collection_model.dart';
import 'package:f69_app/providers/game/collection/collection.dart';
import 'package:f69_app/providers/game/game_list/game_list.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class _GameCollectionCellView extends ConsumerStatefulWidget {
  const _GameCollectionCellView({required this.collection});

  final GameCollectionModel collection;

  @override
  ConsumerState<_GameCollectionCellView> createState() =>
      _GameCollectionCellViewState();
}

class _GameCollectionCellViewState
    extends ConsumerState<_GameCollectionCellView> {
  void _onTapGameCollection(GameCollectionModel collection) {
    ref
        .read(gameCollectionIdVMProvider.notifier)
        .init(collection.gameCollectionId ?? 0);

    ref
        .read(gameListViewByCollectionIdVMProvider.notifier)
        .init(collection.gameCollectionId ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final collectionIdVM = ref.watch(gameCollectionIdVMProvider);

    final active = collectionIdVM == widget.collection.gameCollectionId;

    final color =
        active ? COLOR.hexColor('#eb29c6') : COLOR.hexColor('#999999');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GestureDetector(
        onTap: () {
          _onTapGameCollection(widget.collection);
        },
        child: Text(
          widget.collection.gameCollectionName ?? '',
          style: TextStyle(
              color: color, fontSize: 15, fontWeight: FontWeight.normal),
        ),
      ),
    );
  }
}

class GameCollectionsView extends ConsumerStatefulWidget {
  const GameCollectionsView({super.key});

  @override
  ConsumerState<GameCollectionsView> createState() =>
      _GameCollectionsViewState();
}

class _GameCollectionsViewState extends ConsumerState<GameCollectionsView>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    initGameListByCollectionId();
  }

  void initGameListByCollectionId() {
    ref.read(gameCollectionListVMProvider.notifier).init();
  }

  Widget _buildGameCollection(GameCollectionModel collection, bool isLast) {
    return Row(
      children: [
        const SizedBox(width: 10),
        _GameCollectionCellView(collection: collection),
        if (!isLast) const SizedBox(width: 10),
        if (!isLast)
          Container(width: 1, height: 10, color: COLOR.hexColor('#eeeeee')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final collections = ref.watch(gameCollectionListVMProvider);

    final length = collections.length;

    final children = collections
        .asMap()
        .map((index, value) =>
            MapEntry(index, _buildGameCollection(value, index == length - 1)))
        .values
        .toList();

    return collections.isEmpty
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
