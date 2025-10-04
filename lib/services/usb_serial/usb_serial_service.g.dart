// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usb_serial_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(usbSerialService)
const usbSerialServiceProvider = UsbSerialServiceProvider._();

final class UsbSerialServiceProvider
    extends
        $FunctionalProvider<
          UsbSerialService,
          UsbSerialService,
          UsbSerialService
        >
    with $Provider<UsbSerialService> {
  const UsbSerialServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usbSerialServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usbSerialServiceHash();

  @$internal
  @override
  $ProviderElement<UsbSerialService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UsbSerialService create(Ref ref) {
    return usbSerialService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsbSerialService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsbSerialService>(value),
    );
  }
}

String _$usbSerialServiceHash() => r'3e56f8b75a2dee8bd73cde7aa1945ffbdcd09503';
