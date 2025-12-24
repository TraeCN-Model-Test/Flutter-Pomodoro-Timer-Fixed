import 'dart:async';
import 'dart:typed_data';
import 'dart:io';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:icofont_flutter/icofont_flutter.dart';

int initialMinutes = 24;
int initialSeconds = 60;
String time = '25:00';
var duration = const Duration(seconds: 1);
var watch = Stopwatch();
FlutterSoundPlayer flutterSoundPlayer = FlutterSoundPlayer();

class PomodoroTimer extends StatefulWidget {
  @override
  PomodoroTimerState createState() => PomodoroTimerState();
}

class PomodoroTimerState extends State<PomodoroTimer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pomodoro Timer'),
      ),
      body: _buildPomodoroTimer(),
    );
  }

  void _startStopwatch() {
    if (_isPlaying()) {
      watch.stop();
    } else {
      watch.start();
      _startTimer();
    }
  }

  void _restart() {
    watch.stop();
    watch.reset();
    setState(() {
      time = '25:00';
    });
  }

  bool _isPlaying() {
    return watch.isRunning;
  }

  Widget _buildPomodoroTimer() {
    return Center(
        child: Column(
      children: <Widget>[
        stopwatch(),
        Expanded(
          flex: 1,
          child: Icon(
            IcoFontIcons.tomato,
            size: 200.00,
          ),
        ),
        Row(children: <Widget>[
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _restart,
            iconSize: 60,
          ),
          IconButton(
            icon: _isPlaying() ? Icon(Icons.pause) : Icon(Icons.play_arrow),
            onPressed: _startStopwatch,
            iconSize: 60,
          )
        ], mainAxisAlignment: MainAxisAlignment.center),
      ],
    ));
  }

  void _startTimer() {
    Timer(duration, _keepRunning);
  }

  void _keepRunning() {
    if (watch.isRunning) {
      _startTimer();
    }

    setState(() {
      int currentMinute = int.parse(watch.elapsed.inMinutes.toString());
      int currentSeconds = int.parse((watch.elapsed.inSeconds % 60).toString());
      int timerMinutes = initialMinutes - currentMinute;
      int timerSeconds = initialSeconds - currentSeconds;

      if (timerSeconds < 60 && timerSeconds >= 0) {
        time = timerMinutes.toString().padLeft(2, '0') +
            ':' +
            timerSeconds.toString().padLeft(2, '0');

        if (time == '00:00') {
          _playSong();
        }
      }
      if (timerMinutes < 0) {
        time = '00:00';
        watch.stop();
      }
    });
  }

  void _playSong() async {
    // 在新版本中，我们需要先初始化播放器
    await flutterSoundPlayer.openPlayer();

    // 下载音频文件到本地
    final response = await http.get(Uri.parse(
        'https://incompetech.com/music/royalty-free/mp3-royaltyfree/Surf%20Shimmy.mp3'));

    // 获取应用程序文档目录
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/surf_shimmy.mp3';

    // 将音频文件保存到本地
    final file = File(filePath);
    await file.writeAsBytes(response.bodyBytes);

    // 播放本地音频文件
    await flutterSoundPlayer.startPlayer(
      fromURI: filePath,
    );

    _setTimeoutForSong(10000);
  }

  void _setTimeoutForSong([int? milliseconds]) {
    const timeout = const Duration(seconds: 10);
    const ms = const Duration(milliseconds: 1);
    var duration = milliseconds == null ? timeout : ms * milliseconds;
    Timer(duration, _stopSong);
  }

  void _stopSong() async {
    await flutterSoundPlayer.stopPlayer();
    await flutterSoundPlayer.closePlayer();
  }
}

Widget stopwatch() {
  return Container(
    margin: EdgeInsets.only(top: 50.0),
    child: Text(
      time,
      style: TextStyle(fontSize: 50),
    ),
  );
}
