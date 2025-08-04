part of 'home_tab.dart';

class MainHomeTab extends StatelessWidget {
  const MainHomeTab({super.key});

  @override
  Widget build(BuildContext context) =>
      _HomeTab(classifyGetter: Api.fetchLongVideoClassifyList);
}
