import 'package:flutter/material.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/desktop/pages/view_camera_tab_page.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:flutter_hbb/models/state_model.dart';
import 'package:provider/provider.dart';

/// multi-tab desktop remote screen
/// 多标签桌面远程屏幕
class DesktopViewCameraScreen extends StatelessWidget {
  final Map<String, dynamic> params;

  DesktopViewCameraScreen({Key? key, required this.params}) : super(key: key) {
      bind.mainInitInputSource();
      stateGlobal.getInputSource(force: true);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: gFFI.ffiModel),
          ChangeNotifierProvider.value(value: gFFI.imageModel),
          ChangeNotifierProvider.value(value: gFFI.cursorModel),
          ChangeNotifierProvider.value(value: gFFI.canvasModel),
        ],
        child: Scaffold(
          // Set transparent background for padding the resize area out of the flutter view.
          // 为填充Flutter视图外的调整大小区域设置透明背景。
          // This allows the wallpaper goes through our resize area. (Linux only now).
          // 这使得壁纸能够通过我们的尺寸调整区域。（目前仅限Linux系统）。
          backgroundColor: isLinux ? Colors.transparent : null,
          body: ViewCameraTabPage(
            params: params,
          ),
        ));
  }
}
