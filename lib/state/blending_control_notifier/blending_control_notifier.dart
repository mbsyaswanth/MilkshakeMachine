// File: blending_control_notifier.dart

import 'dart:async';
import 'dart:typed_data';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/models/blending_state/blending_state_model.dart';
import 'package:swiss_milkshakes/services/modbus/modbus_rtu_framer.dart';
import 'package:swiss_milkshakes/services/modbus/profile_to_modbus_mapper.dart';
import 'package:swiss_milkshakes/services/usb_serial/usb_serial_service.dart';

part 'blending_control_notifier.g.dart';

@riverpod
class BlendingControlNotifier extends _$BlendingControlNotifier {
  late final ModbusRtuFramer _framer;
  late final UsbSerialService _serialService;
  Timer? _monitorTimer;

  final _globalTimesStartAddr = 40002; // 3 registers
  final _stepCountAddr = 40010; // 1 register
  final _sequenceDataStartAddr = 40011; // 72 registers (9 steps x 8 regs each)

  @override
  BlendingState build() {
    _framer = ModbusRtuFramer();
    _serialService = ref.watch(
      usbSerialServiceProvider,
    ); // Watch for connection status
    return BlendingState.initial();
  }

  // --- Private Modbus Response Parser ---
  List<int> _parseModbusResponse(Uint8List response) {
    const int expectedRegisters = 3; // State, Step, Error
    const int expectedDataBytes = expectedRegisters * 2;
    // Expected length: ID(1) + FC(1) + ByteCount(1) + Data(6) + CRC(2) = 11 bytes
    if (response.length < 11) {
      throw Exception('Modbus response too short: ${response.length} bytes.');
    }

    // 1. Validate Header
    const int expectedFc = 3;
    if (response[0] != 1 || response[1] != expectedFc) {
      throw Exception('Invalid Modbus response header (ID/FC mismatch).');
    }

    // 2. Validate CRC
    final responsePayload = response.sublist(0, response.length - 2);
    final receivedCrc =
        (response[response.length - 1] << 8) | response[response.length - 2];
    final calculatedCrc = ModbusRtuFramer.calculateCrc(responsePayload);

    if (receivedCrc != calculatedCrc) {
      throw Exception(
        'Modbus CRC checksum failed. Data integrity compromised.',
      );
    }

    // 3. Extract Data
    final byteCount = response[2];
    if (byteCount != expectedDataBytes) {
      throw Exception('Unexpected byte count in Modbus response: $byteCount.');
    }

    final data = <int>[];
    for (int i = 3; i < 3 + byteCount; i += 2) {
      // Registers are Big Endian (MSB first)
      final value = (response[i] << 8) | response[i + 1];
      data.add(value);
    }

    // Returns [machineState, currentStep, lastError]
    return data;
  }

  // --- Public Execution Method ---
  Future<void> executeBlendSequence(BlendProfile profile) async {
    if (state.machineState == 1) return; // Prevent double-start

    try {
      // 1. Ensure connection
      if (!_serialService.isConnected) {
        await _serialService.connect();
      }

      // 2. Send the entire profile data block
      await _sendProfileData(profile);

      // 3. Send the START command (Coil 00001 = TRUE)
      final startCommand = _framer.buildWriteCoilCommand(1, true);
      await _serialService.sendCommand(startCommand);

      // 4. Update HMI state and start monitoring
      state = state.copyWith(machineState: 1, activeProfileName: profile.name);
      // _startMonitoring(); // disabled for testing
    } catch (e) {
      state = state.copyWith(
        lastError: 'Execution Failed: ${e.toString()}',
        machineState: 2,
      );
      _monitorTimer?.cancel();
    }
  }

  // --- Private Data Sending Logic (from previous steps) ---
  Future<void> _sendProfileData(BlendProfile profile) async {
    // Logic to build and send FC 16 commands for 40002 (times) and 40010 (count)
    // ... (Use profile_to_modbus_mapper.dart and usb_serial_service.dart here)
    // This is the implementation of steps 1, 2, and 3 from the previous response.
    // Use a local mapper instance if it's not a dependency of the Notifier
    final mapper = ModbusMapper();

    // --- Transaction 1: Global Time Parameters (3 registers) ---
    final List<int> globalTimes = [
      profile.heaterTime,
      profile.washingTime,
      profile.fillingTime,
    ];

    // Build FC 16 command to write 3 registers starting at 40002
    final globalTimesCommand = _framer.buildWriteRegistersCommand(
      _globalTimesStartAddr,
      globalTimes,
    );

    // Send command and check for PIC response
    await _serialService.sendCommand(globalTimesCommand);
    print('Modbus Tx: Global Times sent to $_globalTimesStartAddr.');

    // --- Transaction 2: Step Count (1 register) ---
    final stepCountCommand = _framer.buildWriteRegistersCommand(
      _stepCountAddr,
      [profile.steps.length],
    );

    await _serialService.sendCommand(stepCountCommand);
    print('Modbus Tx: Step Count sent to $_stepCountAddr.');

    // --- Transaction 3: Full Sequence Data (9 steps * 8 regs = 72 registers) ---
    // The mapper is responsible for flattening the complex BlendStep list.
    final List<int> sequenceData = mapper.mapStepsToRegisters(profile);

    // if (sequenceData.length != 72) {
    //   throw Exception(
    //     'Mapper error: Expected 72 registers for steps, got ${sequenceData.length}.',
    //   );
    // }

    // Build FC 16 command to write 72 registers starting at 40011
    final sequenceDataCommand = _framer.buildWriteRegistersCommand(
      _sequenceDataStartAddr,
      sequenceData,
    );

    await _serialService.sendCommand(sequenceDataCommand);
    print(
      'Modbus Tx: ${sequenceData.length} sequence registers sent to $_sequenceDataStartAddr.',
    );

    // NOTE: The final step (sending the Coil ON command) is handled
    // separately in executeBlendSequence to ensure the PIC only starts
    // AFTER all data has been written successfully.
  }

  // --- Private Monitoring Logic ---
  void _startMonitoring() {
    // Cancel any existing timer
    _monitorTimer?.cancel();

    // Start polling the PIC's status registers (40050, 40051, 40052)
    _monitorTimer = Timer.periodic(const Duration(milliseconds: 250), (
      timer,
    ) async {
      try {
        const int statusStartAddr = 40050;
        final readCommand = _framer.buildReadRegistersCommand(
          statusStartAddr,
          3,
        ); // FC 3
        final response = await _serialService.sendCommand(readCommand);

        if (response != null) {
          // Placeholder: You need a function to parse the 3 registers from the RTU response
          final status = _parseModbusResponse(response);

          state = state.copyWith(
            machineState: status[0],
            currentStep: status[1],
            lastError: status[2] > 0 ? 'Fault Code ${status[2]}' : '',
          );

          if (status[0] == 3) {
            // Complete state
            _monitorTimer?.cancel();
            state = state.copyWith(activeProfileName: 'Finished');
          }
          if (status[0] == 2) {
            // Error state
            _monitorTimer?.cancel();
          }
        }
      } catch (e) {
        // Handle communication failure during monitoring
        _monitorTimer?.cancel();
        state = state.copyWith(
          lastError: 'Comm Error: ${e.toString()}',
          machineState: 2,
        );
      }
    });
  }

  void stopMonitoring() {
    _monitorTimer?.cancel();
    // Optional: Send a command to the PIC to halt execution if necessary
  }
}
