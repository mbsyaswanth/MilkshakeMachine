// File: debug_console_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:collection';
import 'package:swiss_milkshakes/services/usb_serial/usb_serial_service.dart';
import 'package:swiss_milkshakes/utils/debugging_helpers.dart';

class DebugConsoleWidget extends ConsumerStatefulWidget {
  // add an optional height parameter
  final double height;
  const DebugConsoleWidget({super.key, this.height = 120});

  @override
  ConsumerState<DebugConsoleWidget> createState() => _DebugConsoleWidgetState();
}

class _DebugConsoleWidgetState extends ConsumerState<DebugConsoleWidget> {
  // Use a fixed-size queue to only keep the last few packets
  final Queue<String> _logQueue = ListQueue(8);
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // 1. Get the debug stream from the serial service
    final stream = ref.read(usbSerialServiceProvider).debugCommandStream;

    // 2. Listen to the stream and update the state (add the packet to the queue)
    stream.listen((commandBytes) {
      if (!mounted) return;

      // final hexString = bytesToHexString(commandBytes);

      setState(() {
        if (_logQueue.length == 8) {
          _logQueue.removeFirst(); // Remove the oldest entry
        }
        _logQueue.addLast('TX: $commandBytes'); // Add the new entry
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
            'Modbus RTU Debug Console (Last 8 TX)',
            style: TextStyle(
              color: Colors.greenAccent,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(color: Colors.grey),
          // Display log entries
          SizedBox(
            height: widget.height,
            child: Scrollbar(
              thumbVisibility: true,
              radius: const Radius.circular(4),
              controller: _controller,
              child: ListView(
                controller: _controller,
                children: [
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
                      ,
                ],
              ),
            ),
          ),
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
