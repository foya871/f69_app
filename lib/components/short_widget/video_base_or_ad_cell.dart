import 'package:flutter/material.dart';

import '../../model/video_base_model.dart';
import '../../utils/ad_utils.dart';
import '../ad_banner/universal_banner.dart';
import 'video_base_cell.dart';

enum _Mode { small, big, userBig, bigVertical }

class VideoBaseOrAdCell extends StatelessWidget {
  final VideoBaseOrAdPlaceHolderModel model;
  final _Mode _mode;
  final VoidCallback? onTapVideo;

  const VideoBaseOrAdCell.small(this.model, {super.key, this.onTapVideo})
      : _mode = _Mode.small;
  const VideoBaseOrAdCell.big(this.model, {super.key, this.onTapVideo})
      : _mode = _Mode.big;
  const VideoBaseOrAdCell.bigVertical(this.model, {super.key, this.onTapVideo})
      : _mode = _Mode.bigVertical;
  const VideoBaseOrAdCell.userBig(this.model, {super.key, this.onTapVideo})
      : _mode = _Mode.userBig;

  @override
  Widget build(BuildContext context) {
    if (_mode == _Mode.small) {
      if (model is VideoBaseModel) {
        return VideoBaseCell.small(
          video: model,
          tap: onTapVideo,
        );
      } else if (model is InsertAdPlaceHolderModel) {
        return SizedBox(
          width: VideoBaseCell.smallWidth,
          height: VideoBaseCell.smallImageHeight,
          child: UniversalBanner.fromPlaceholder(
            model,
            height: 200,
          ),
        );
      }
    } else if (_mode == _Mode.big) {
      if (model is VideoBaseModel) {
        return VideoBaseCell.big(
          video: model,
          tap: onTapVideo,
        );
      } else if (model is InsertAdPlaceHolderModel) {
        return SizedBox(
          width: VideoBaseCell.bigWidth,
          child: UniversalBanner.fromPlaceholder(
            model,
            height: VideoBaseCell.bigImageHeight,
          ),
        );
      }
    } else if (_mode == _Mode.bigVertical) {
      if (model is VideoBaseModel) {
        return VideoBaseCell.bigVertical(
          video: model,
          tap: onTapVideo,
        );
      } else if (model is InsertAdPlaceHolderModel) {
        return SizedBox(
          width: VideoBaseCell.bigVerticalWidth,
          child: UniversalBanner.fromPlaceholder(
            model,
            height: VideoBaseCell.bigVerticalImageHeight,
          ),
        );
      }
    } else if (_mode == _Mode.userBig) {
      if (model is VideoBaseModel) {
        return VideoBaseCell.userBig(
          video: model,
          tap: onTapVideo,
        );
      } else if (model is InsertAdPlaceHolderModel) {
        return SizedBox(
          width: VideoBaseCell.userBigWidth,
          height: VideoBaseCell.userBigImageHeight,
          child: UniversalBanner.fromPlaceholder(
            model,
            height: VideoBaseCell.userBigImageHeight,
          ),
        );
      }
    }

    assert(false, 'VideoBaseOrAdCell:bad model $model');
    return const SizedBox.shrink();
  }
}
