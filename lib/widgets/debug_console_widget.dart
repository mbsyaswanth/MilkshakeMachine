// File: debug_console_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:collection';
import 'package:swiss_milkshakes/services/usb_serial/usb_serial_service.dart';
import 'package:swiss_milkshakes/utils/debugging_helpers.dart';

class DebugConsoleWidget extends ConsumerStatefulWidget {
  const DebugConsoleWidget({super.key});

  @override
  ConsumerState<DebugConsoleWidget> createState() => _DebugConsoleWidgetState();
}

class _DebugConsoleWidgetState extends ConsumerState<DebugConsoleWidget> {
  // Use a fixed-size queue to only keep the last few packets
  final Queue<String> _logQueue = ListQueue(4);

  @override
  void initState() {
    super.initState();
    // 1. Get the debug stream from the serial service
    final stream = ref.read(usbSerialServiceProvider).debugCommandStream;

    // 2. Listen to the stream and update the state (add the packet to the queue)
    stream.listen((commandBytes) {
      if (!mounted) return;

      final hexString = bytesToHexString(commandBytes);

      setState(() {
        if (_logQueue.length == 4) {
          _logQueue.removeFirst(); // Remove the oldest entry
        }
        _logQueue.addLast('TX: $hexString'); // Add the new entry
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Modbus RTU Debug Console (Last 4 TX)',
            style: TextStyle(
              color: Colors.greenAccent,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(color: Colors.grey),
          // Display log entries
          ..._logQueue
              .map(
                (logEntry) => Text(
                  logEntry,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.visible,
                ),
              )
              .toList(),
          if (_logQueue.isEmpty)
            const Text(
              'Awaiting blend sequence start...',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
        ],
      ),
    );
  }
}
