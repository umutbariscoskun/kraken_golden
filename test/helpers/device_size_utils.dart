import 'package:flutter/material.dart';

import 'golden_test_device_scenario.dart';

class DeviceSizeUtil {
  static const List<GoldenTestDevice> goldenTestDevices = [
    iphoneSe3GoldenTestDevice,
    iphone12GoldenTestDevice,
    iphone12ProMaxGoldenTestDevice,
  ];

  static const Size iphoneSe3Size = Size(375, 667);
  static const Size iphone12Size = Size(390, 844);
  static const Size iphone12ProMaxSize = Size(428, 926);

  static const GoldenTestDevice iphoneSe3GoldenTestDevice = GoldenTestDevice(name: 'iphoneSE3', size: iphoneSe3Size);
  static const GoldenTestDevice iphone12GoldenTestDevice = GoldenTestDevice(name: 'iphone12', size: iphone12Size);
  static const GoldenTestDevice iphone12ProMaxGoldenTestDevice =
      GoldenTestDevice(name: 'iphone12ProMax', size: iphone12ProMaxSize);
}
