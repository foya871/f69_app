import 'package:f69_app/modules/resource_feed/resource_feed.dart';
import 'package:flutter/material.dart';

class ResourceFeedViewPage extends StatefulWidget {
  const ResourceFeedViewPage({super.key, required this.resourceId});

  final int resourceId;
  @override
  State<ResourceFeedViewPage> createState() => _ResourceFeedViewPageState();
}

class _ResourceFeedViewPageState extends State<ResourceFeedViewPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ResourceFeedView(
        resourceId: widget.resourceId,
      ),
    );
  }
}
