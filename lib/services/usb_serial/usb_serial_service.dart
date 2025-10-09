// File: usb_serial_service.dart

import 'dart:async';
import 'dart:typed_data';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:usb_serial/usb_serial.dart';
part 'usb_serial_service.g.dart';

// Note: You must ensure the correct serial parameters match the PIC firmware
const int baudRate = 9600;

class UsbSerialService {
  UsbPort? _port;
  bool isConnected = false;

  // 1. StreamController to broadcast raw commands for debugging
  final StreamController<Uint8List> _debugCommandStreamController =
      StreamController<Uint8List>.broadcast();

  // Public stream getter for the UI to listen to
  Stream<Uint8List> get debugCommandStream =>
      _debugCommandStreamController.stream;

  Future<void> connect() async {
    List<UsbDevice> devices = await UsbSerial.listDevices();
    if (devices.isEmpty) throw Exception('No USB devices found.');

    _port = await devices.first.create();
    if (_port == null) throw Exception('Failed to open USB port.');

    await _port!.open();
    await _port!.setPortParameters(baudRate, 8, 1, UsbPort.PARITY_NONE);
    isConnected = true;
  }

  /// Sends a complete Modbus RTU command packet.
  Future<Uint8List?> sendCommand(Uint8List command) async {
    if (!isConnected) throw Exception('Serial port is not connected.');

    // DEBUGGING STEP: Add the command to the stream before sending
    _debugCommandStreamController.add(command);

    await _port!.write(command);

    return null;

    // Wait for the PIC's response packet (requires careful stream handling in real world)
    // We are simplifying to .first for demonstration.
    // return _port!.inputStream!.first.timeout(
    //   const Duration(milliseconds: 1000),
    // );
  }

  Future<void> disconnect() async {
    // 1. Check if the port is open and connected before attempting to close
    if (isConnected && _port != null) {
      try {
        await _port!.close();
        _port = null;
        isConnected = false;
        print('🔌 USB Serial port disconnected successfully.');
      } catch (e) {
        print('⚠️ Error during USB port closure: $e');
        // Handle failure to close gracefully
      }
    }
  }
}

@Riverpod(keepAlive: true)
UsbSerialService usbSerialService(Ref ref) {
  // We use keepAlive: true because the service manages a persistent hardware connection.
  final service = UsbSerialService();

  // Optional: Add a lifecycle hook to ensure the port is closed when the app is shut down
  // or the provider is discarded (though keepAlive: true makes this less likely).
  ref.onDispose(() {
    service.disconnect();
  });

  // Important: Do NOT call connect() here. Connection is an asynchronous operation
  // that must be initiated explicitly (e.g., when the user attempts to send data).

  return service;
}
