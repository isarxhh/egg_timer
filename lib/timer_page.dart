import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'egg_types.dart';
import 'package:vibration/vibration.dart';
import 'package:assets_audio_player/assets_audio_player.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'main.dart';

class TimerPage extends StatefulWidget {
  final EggType eggType;

  const TimerPage({super.key, required this.eggType});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  int remaining = 0;
  bool running = false;
  final AssetsAudioPlayer _player = AssetsAudioPlayer();

  @override
  void initState() {
    super.initState();
    remaining = widget.eggType.seconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _player.dispose();
    super.dispose();
  }

  void startTimer() {
    if (running) return;
    setState(() => running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) async {
      if (remaining <= 0) {
        t.cancel();
        setState(() => running = false);
        await onDone();
        return;
      }
      setState(() => remaining--);
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    setState(() => running = false);
  }

  Future<void> onDone() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: 800);
    }
    try {
      await _player.open(Audio('assets/sounds/ding.mp3'));
    } catch (e) {
      debugPrint('Error Playing sound: $e');
    }

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'egg_timer_channel',
          'Egg Timer Notifications',
          channelDescription: 'Notification when egg timer finishes',
          importance: Importance.max,
          priority: Priority.high,
        );
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );
    await flutterLocalNotificationsPlugin.show(
      0,
      'Egg Ready!',
      '${widget.eggType.name} is done.',
      platformChannelSpecifics,
    );

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Done!'),
          content: Text('Your ${widget.eggType.name} is ready.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  String formatTime(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.eggType.seconds;
    final percent = total == 0 ? 0.0 : (1 - (remaining / total));
    return Scaffold(
      appBar: AppBar(title: Text(widget.eggType.name)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 180.0,
              lineWidth: 16.0,
              percent: percent.clamp(0.0, 1.0),
              animation: true,
              animateFromLastPercent: true,
              circularStrokeCap: CircularStrokeCap.round,
              progressColor: Colors.amber,
              backgroundColor: Colors.amber.shade100,
              center: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Image.asset(widget.eggType.asset),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatTime(remaining),
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: running ? pauseTimer : startTimer,
                  icon: Icon(running ? Icons.pause : Icons.play_arrow),
                  label: Text(running ? 'Pause' : 'Start'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    _timer?.cancel();
                    setState(() {
                      remaining = total;
                      running = false;
                    });
                  },
                  icon: const Icon(Icons.replay),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
