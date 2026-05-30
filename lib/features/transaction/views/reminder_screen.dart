import 'package:alarm/alarm.dart';
import 'package:alarm/model/alarm_settings.dart';
import 'package:expensetrackerapp/features/transaction/models/alarm_model.dart';
import 'package:expensetrackerapp/features/transaction/providers/time_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expensetrackerapp/features/transaction/widget/textfield_button.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:expensetrackerapp/features/transaction/widget/custom_alert_dialog.dart';
import 'package:expensetrackerapp/features/transaction/widget/custom_elevated_button.dart';
import 'package:expensetrackerapp/features/transaction/widget/alarm_card.dart';
import 'dart:io';

class ReminderScreen extends ConsumerStatefulWidget {
  const ReminderScreen({super.key});

  @override
  ConsumerState<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends ConsumerState<ReminderScreen> {
  late TextEditingController _nameController;
  late TextEditingController _datePickerController;
  late TextEditingController _categoryPickerController;
  late TextEditingController _descriptionController;
  late TextEditingController _timePickerController;
  late TextEditingController _ringtoneController;
  @override
  void initState() {
    super.initState();

    _datePickerController = TextEditingController();
    _categoryPickerController = TextEditingController();
    _descriptionController = TextEditingController();
    _timePickerController = TextEditingController();
    _nameController = TextEditingController();
    _ringtoneController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _datePickerController.dispose();
    _categoryPickerController.dispose();
    _descriptionController.dispose();
    _timePickerController.dispose();
    _ringtoneController.dispose();
    super.dispose();
  }

  Future<void> datePicking() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      String formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      _datePickerController.text = formattedDate;
      ref.read(datePickerProvider.notifier).state = pickedDate;
    }
  }

  Future<void> timePicking() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      String formattedTime = "${pickedTime.hour}:${pickedTime.minute}";
      _timePickerController.text = formattedTime;
      ref.read(timePickerProvider.notifier).state = pickedTime;
    }
  }

  Future<void> filePicking() async {
    FilePickerResult? result = await FilePicker.pickFiles();
    if (result != null) {
      ref.read(alarmAudioProvider.notifier).state = result.files.first.path!;
    } else {
      return;
    }
  }

  List<String> incomeCategory = [
    "Salary",
    "Business",
    "Investment",
    "Loan",
    "Gift",
    "Other",
  ];

  List<String> outcomeCategory = [
    "Food",
    "Clothing",
    "Transportation",
    "Entertainment",
    "Health",
    "Other",
  ];

  List<String> chosenCategory = [];

  List<String> fewAlarms = ["fashioned", "police", "siren", "other"];

  void showModalBottom() {
    ref.read(viewSegmentedButtonProvider.notifier).state.first ==
            ViewType.income
        ? chosenCategory = incomeCategory
        : chosenCategory = outcomeCategory;
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView.builder(
          itemCount: chosenCategory.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(chosenCategory[index]),
              onTap: () {
                _categoryPickerController.text = chosenCategory[index];
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  void showModalBottomAlarms() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView.builder(
          itemCount: fewAlarms.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(fewAlarms[index]),
              onTap: () {
                switch (index) {
                  case 0:
                    ref.read(alarmAudioProvider.notifier).state =
                        "assets/audio/fashioned.mp3";
                        _ringtoneController.text = "Fashioned";
                    break;
                  case 1:
                    ref.read(alarmAudioProvider.notifier).state =
                        "assets/audio/police.mp3";
                        _ringtoneController.text = "Police";
                    break;
                  case 2:
                    ref.read(alarmAudioProvider.notifier).state =
                        "assets/audio/siren.mp3";
                        _ringtoneController.text = "Siren";
                    break;
                  case 3:
                    break;
                  default:
                }
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  void saveData() async {
    if (_datePickerController.text.isEmpty) {
      ref.read(errorTextDateProvider.notifier).state = "Please Fill the Date!";
      return;
    }
    if (_categoryPickerController.text.isEmpty) {
      ref.read(errorTextCategoryProvider.notifier).state =
          "Please Fill the Category!";
      return;
    }
    if (_timePickerController.text.isEmpty) {
      ref.read(errorTextTimeProvider.notifier).state = "Please Fill the Time!";
      return;
    }
    if (_ringtoneController.text.isEmpty) {
      ref.read(errorTextRingtoneProvider.notifier).state =
          "Please Fill the Ringtone!";
      return;
    }
    DateTime? alarmTarget = DateTime(
      ref.read(datePickerProvider).year,
      ref.read(datePickerProvider).month,
      ref.read(datePickerProvider).day,
      ref.read(timePickerProvider).hour,
      ref.read(timePickerProvider).minute,
    );
    int alarmId = DateTime.now().millisecondsSinceEpoch % 10000;
    final alarmSettings = AlarmSettings(
      id: alarmId,
      dateTime: alarmTarget,
      assetAudioPath: ref.read(alarmAudioProvider),
      volumeSettings: VolumeSettings.fade(fadeDuration: Duration(seconds: 1)),
      notificationSettings: NotificationSettings(
        title: _categoryPickerController.text,
        body: _descriptionController.text,
        stopButton: "Hop",
      ),
    );

    await ref
        .read(loadAlarmProvider.notifier)
        .addData(
          AlarmModel(
            id: alarmId.toString(),
            category: _categoryPickerController.text,
            description: _descriptionController.text,
            date: alarmTarget,
            isActive: true,
            audioPath: ref.read(alarmAudioProvider),
          ),
        );
    await Alarm.set(alarmSettings: alarmSettings);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: "Success",
          onFirstConfirm: () {
            context.pop();
          },
          content: "Data saved successfully",
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final loadAlarm = ref.watch(loadAlarmProvider);
    final errorTextDate = ref.watch(errorTextDateProvider);
    final errorTextCategory = ref.watch(errorTextCategoryProvider);
    final errorTextTime = ref.watch(errorTextTimeProvider);
    final errorTextRingtone = ref.watch(errorTextRingtoneProvider);
    var now = DateTime.now();
    List<AlarmModel> alarmList = loadAlarm;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Reminder",
          style: GoogleFonts.poppins(color: Colors.purple, fontSize: 16),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
        ),
      ),
      body: Column(
        children: [
          TextfieldButton(
            control: _datePickerController,
            hint: "${now.day}/${now.month}/${now.year}",
            suffix: Icons.calendar_month,
            tap: datePicking,
            readStatus: true,
            errorMessage: errorTextDate,
          ),
          SizedBox(height: 12),
          TextfieldButton(
            control: _categoryPickerController,
            hint: "Choose a Category",
            suffix: Icons.arrow_downward,
            tap: showModalBottom,
            readStatus: true,
            errorMessage: errorTextCategory,
          ),
          SizedBox(height: 12),
          TextfieldButton(
            control: _descriptionController,
            hint: "Description",
            suffix: Icons.edit,
            tap: () {},
            readStatus: false,
            errorMessage: null,
          ),
          SizedBox(height: 12),
          TextfieldButton(
            control: _timePickerController,
            hint: "${TimeOfDay.now().hour}:${TimeOfDay.now().minute}",
            suffix: Icons.alarm,
            tap: timePicking,
            readStatus: true,
            errorMessage: errorTextTime,
          ),
          SizedBox(height: 12),
          TextfieldButton(
            control: _ringtoneController,
            hint: "Choose a Ringtone",
            suffix: Icons.alarm,
            tap: showModalBottomAlarms,
            readStatus: true,
            errorMessage: errorTextRingtone,
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: alarmList.length,
              itemBuilder: (context, index) {
                return AlarmCard(alarm: alarmList[index]);
              },
            ),
          ),
          SizedBox(height: 20),
          CustomElevatedButton(
            pressed: () {
              saveData();
              
            },
            textInButton: "Save",
          ),
        ],
      ),
    );
  }
}
