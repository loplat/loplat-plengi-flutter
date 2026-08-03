import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loplat_plengi/loplat_plengi.dart';
import 'package:loplat_plengi/loplat_plengi_platform_interface.dart';
import 'package:loplat_plengi/loplat_plengi_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final LoplatPlengiPlatform initialPlatform = LoplatPlengiPlatform.instance;
  const MethodChannel channel = MethodChannel('loplat_plengi');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      return '42';
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('$MethodChannelLoplatPlengi is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelLoplatPlengi>());
  });

  test('getPlatformVersion', () async {
    expect(await LoplatPlengiPlugin.getPlatformVersion, '42');
  });
}
