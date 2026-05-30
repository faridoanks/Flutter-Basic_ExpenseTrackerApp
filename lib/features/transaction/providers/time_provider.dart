import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/models/alarm_model.dart';
import 'package:expensetrackerapp/core/database/database_helper.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';

class AlarmProvider extends Notifier<List<AlarmModel>> {
  final db = DatabaseHelper.instance;
  @override
  List<AlarmModel> build() {
    loadData();
    return [];
  }

  Future<void> loadData() async {
    final loadAlarm = await db.loadAlarm();

    final loadAll = loadAlarm.map((data) => AlarmModel.fromMap(data)).toList();

    state = loadAll;
  }

  Future<void> addData(AlarmModel alarm) async {
    await db.insertAlarm(alarm);
    loadData();
  }

  Future<void> updateData(AlarmModel alarm) async {
    await db.updateAlarm(alarm);
    loadData();
  }

  Future<void> deleteData(int id) async {
    await db.deleteAlarm(id);
    loadData();
  }
}

final loadAlarmProvider = NotifierProvider<AlarmProvider, List<AlarmModel>>(() {
  return AlarmProvider();
});

final alarmAudioProvider = StateProvider<String>((ref) {
  return "";
});
