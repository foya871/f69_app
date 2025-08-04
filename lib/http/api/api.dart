import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:f69_app/services/storage_service.dart';
import 'package:get/get.dart';

import '../../model/play/video_detail_model.dart';
import '../../model/resource/resource_video_model.dart';
import '../service/api_service.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/model/community/community_topic_model.dart';
import 'package:f69_app/model/resource/resource_release_model.dart';
import 'package:f69_app/model/resource/resource_topic_model.dart';
import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:f69_app/models/product_cell_model/product_cell_model.dart';

import '../../model/announcement/app_update.dart';
import '../../model/blogger/blogger_models.dart';
import '../../model/comment/comment_model.dart';
import '../../model/deduct/deduct_models.dart';
import '../../model/flashsale/flash_sale_models.dart';
import '../../model/home/home_models.dart';
import '../../model/jhs/jhs_models.dart';
import '../../model/mine/record_model.dart';
import '../../model/mine/resource_model.dart';
import '../../model/mine/service_model.dart';
import '../../model/mine/share_link_model.dart';
import '../../model/mine/share_record_model.dart';
import '../../model/pay/pay_link_model.dart';
import '../../model/pay/recharge_request_model.dart';
import '../../model/station_model.dart';
import '../../model/sys/sys_models.dart';
import '../../model/theme/theme_models.dart';
import '../../model/video_base_model.dart';
import '../../utils/enum.dart';
import '../service/api_code.dart';
import '../service/base_repsponse_model.dart';

part 'api_blogger.dart';
part 'api_classify.dart';
part 'api_deduct.dart';
part 'api_flash_sale.dart';
part 'api_jhs.dart';
part 'api_mine.dart';
part 'api_my_purchase.dart';
part 'api_player.dart';
part 'api_station.dart';
part 'api_sys.dart';
part 'api_theme.dart';
part 'api_user.dart';
part 'api_video.dart';
part 'api_resource.dart';
part 'api_community.dart';
part 'api_short_player.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
