// File: modbus_rtu_framer.dart

import 'dart:typed_data';

class ModbusRtuFramer {
  static const int _writeMultipleRegistersFn = 16;
  static const int _writeSingleCoilFn = 5;
  static const int _plcAddress = 1; // Default Slave ID for the PIC
  static const int _readHoldingRegistersFn = 3;

  // Standard CRC-16 Calculation (requires a lookup table or loop implementation)
  static int calculateCrc(Uint8List bytes) {
    // NOTE: This implementation is placeholder. Use a robust, verified
    // CRC-16-MODBUS implementation in production code.
    int crc = 0xFFFF;
    for (int i = 0; i < bytes.length; i++) {
      crc ^= bytes[i];
      for (int j = 0; j < 8; j++) {
        if ((crc & 0x0001) != 0) {
          crc >>= 1;
          crc ^= 0xA001;
        } else {
          crc >>= 1;
        }
      }
    }
    return crc;
  }

  /// Builds a command to write multiple 16-bit registers (FC 16).
  Uint8List buildWriteRegistersCommand(int startAddress, List<int> values) {
    final int regCount = values.length;
    final int byteCount = regCount * 2;
    final writer = BytesBuilder();

    // Address (1), Function (1), Start Addr (2), Reg Count (2), Byte Count (1)
    writer.addByte(_plcAddress);
    writer.addByte(_writeMultipleRegistersFn);
    writer.addByte((startAddress >> 8) & 0xFF);
    writer.addByte(startAddress & 0xFF);
    writer.addByte((regCount >> 8) & 0xFF);
    writer.addByte(regCount & 0xFF);
    writer.addByte(byteCount);

    // Data (N * 2 bytes)
    for (int value in values) {
      writer.addByte((value >> 8) & 0xFF); // MSB
      writer.addByte(value & 0xFF); // LSB
    }

    final payload = writer.toBytes();
    final crc = calculateCrc(payload);

    writer.addByte(crc & 0xFF); // CRC LSB
    writer.addByte((crc >> 8) & 0xFF); // CRC MSB

    return writer.toBytes();
  }

  /// Builds a command to write a single Coil (FC 5).
  Uint8List buildWriteCoilCommand(int address, bool value) {
    final int coilValue = value ? 0xFF00 : 0x0000;

    final writer = BytesBuilder();
    writer.addByte(_plcAddress);
    writer.addByte(_writeSingleCoilFn);
    writer.addByte((address >> 8) & 0xFF);
    writer.addByte(address & 0xFF);
    writer.addByte((coilValue >> 8) & 0xFF);
    writer.addByte(coilValue & 0xFF);

    final payload = writer.toBytes();
    final crc = calculateCrc(payload);

    writer.addByte(crc & 0xFF);
    writer.addByte((crc >> 8) & 0xFF);

    return writer.toBytes();
  }

  /// Builds a command to read multiple 16-bit holding registers (FC 3).
  Uint8List buildReadRegistersCommand(int startAddress, int regCount) {
    // Command structure: Addr (1) + FC (1) + Start Addr (2) + Reg Count (2) + CRC (2) = 8 bytes
    final writer = BytesBuilder();

    writer.addByte(_plcAddress); // 1. Slave Address
    writer.addByte(_readHoldingRegistersFn); // 2. Function Code (3)
    writer.addByte((startAddress >> 8) & 0xFF); // 3. Start Address MSB
    writer.addByte(startAddress & 0xFF); // Start Address LSB
    writer.addByte((regCount >> 8) & 0xFF); // 4. Register Count MSB
    writer.addByte(regCount & 0xFF); // Register Count LSB

    final payload = writer.toBytes();
    final crc = calculateCrc(payload);

    writer.addByte(crc & 0xFF); // 5. CRC LSB
    writer.addByte((crc >> 8) & 0xFF); // 5. CRC MSB

    return writer.toBytes();
  }
}
