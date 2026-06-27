import 'package:dream_atlas/providers/sleep_provider.dart';
import 'package:dream_atlas/styles/app_colors.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/utils/sleep_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SleepCard extends ConsumerWidget {
  const SleepCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(sleepProvider); // ui rebuilds when sleep is logged
    final todayEntry = ref.read(sleepProvider.notifier).todayEntry;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration,
      child: Row(
        children: [
          Icon(Icons.bedtime, color: AppColors.nightSky, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: todayEntry == null
                ? Text(
                    'Last night\'s sleep',
                    style: AppStyles.body,
                  )
                : Text(
                    'Logged ${formatHours(todayEntry.hours)} hours of sleep',
                    style: AppStyles.body,
                  ),
          ),
          const SizedBox(width: 10),
          TextButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return _LogSleep(initialHours: todayEntry?.hours);
                },
              );
            },
            child: Text(
              todayEntry == null ? 'Log' : 'Edit',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.nightSky),
            ),
          ),
        ],
      ),
    );
  }
}

// text field for logging sleep
class _LogSleep extends ConsumerStatefulWidget {
  final double? initialHours;
  const _LogSleep({this.initialHours});

  @override
  ConsumerState<_LogSleep> createState() => _LogSleepState();
}

class _LogSleepState extends ConsumerState<_LogSleep> {
  late TextEditingController _hoursController;

  @override
  void initState() {
    super.initState();
    _hoursController = TextEditingController(
      text: widget.initialHours == null ? '' : widget.initialHours.toString(),
    ); // fills the field if there's already a value for today
  }

  @override
  void dispose() {
    _hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.tertiary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: AppColors.nightSky, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 45),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Log Sleep', style: AppStyles.titleMedium),
            const SizedBox(height: 16),

            TextField(
              controller: _hoursController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true), // allows decimal input
              style: AppStyles.body,
              decoration: const InputDecoration(
                labelText: 'Hours slept',
                filled: true,
                fillColor: AppColors.background,
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // turns the typed text into a number
                  // returns null if fails
                  final hours = double.tryParse(_hoursController.text);
                  
                  // save if the number is between 0-24
                  if (hours != null && hours > 0 && hours <= 24) {
                    ref.read(sleepProvider.notifier).logSleep(
                      date: DateTime.now(),
                      hours: hours,
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  'Save',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}