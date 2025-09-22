import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';

import 'device_size_utils.dart';

class GoldenTestDeviceScenario extends StatelessWidget {
  const GoldenTestDeviceScenario({
    required this.child,
    required this.name,
    this.devices = DeviceSizeUtil.goldenTestDevices,
    super.key,
  });

  final List<GoldenTestDevice> devices;
  final Widget child;
  final String name;

  @override
  Widget build(BuildContext context) {
    return GoldenTestGroup(
      columns: devices.length,
      children: devices
          .map(
            (device) => GoldenTestScenario(
              name: '${device.name}\n$name',
              constraints: BoxConstraints(
                maxWidth: device.size.width,
                maxHeight: device.size.height,
                minWidth: device.size.width,
                minHeight: device.size.height,
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: device.size,
                ),
                child: child,
              ),
            ),
          )
          .toList(),
    );
  }
}

class GoldenTestDevice {
  const GoldenTestDevice({
    required this.name,
    required this.size,
  });

  final String name;
  final Size size;
}
