import 'dart:io';
import 'package:flutter/material.dart';
import 'package:expensetrackerapp/features/transaction/models/alarm_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:expensetrackerapp/features/transaction/providers/time_provider.dart';
import 'package:alarm/alarm.dart';
import 'package:alarm/model/alarm_settings.dart';

class AlarmCard extends ConsumerWidget {
  final AlarmModel alarm;
  const AlarmCard({super.key, required this.alarm});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        leading: const Icon(Icons.alarm, color: Colors.purple, size: 30),
        title: Text(
          "${alarm.category} - ${alarm.date?.hour.toString().padLeft(2, '0')}:${alarm.date?.minute.toString().padLeft(2, '0')}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(alarm.description ?? "No description"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () async {

            await Alarm.stop(int.parse(alarm.id!));
          
            ref.read(loadAlarmProvider.notifier).deleteData(int.parse(alarm.id!));
          },
        ),
      ),
    );
  }
}