/*
 * @Author: ziqi jhzq12345678
 * @Date: 2025-01-06 08:59:00
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 13:53:31
 * @FilePath: /f69_app/lib/src/components/game_cell/game_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:f69_app/views/games/game_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GameCellView extends StatelessWidget {
  final GameCellModel game;

  const GameCellView({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => GameDetailViewPage(id: game.gameId!)));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 162 / 90, // 正方形图片
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(8.w)),
              child: Stack(alignment: Alignment.center, children: [
                Positioned.fill(
                  child: ImageView(
                    src: game.coverPicture ?? '',
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.only(bottomLeft: Radius.circular(8.w)),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 0),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                      ),
                      child: Text(
                        '18+',
                        style: TextStyle(
                            fontSize: 10.w,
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
                EdgeInsets.only(left: 5.w, right: 5.w, top: 8.w, bottom: 0),
            child: Text(
              game.gameName ?? '',
              style: TextStyle(
                  fontSize: 13.w,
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
