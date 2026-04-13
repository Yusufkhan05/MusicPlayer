import 'package:flutter/material.dart';
import 'package:MusicPlayer/models/music.dart';

class MusicPage extends StatefulWidget {

  final MusicModel music;
  const MusicPage({super.key, required this.music});

  @override
  State<MusicPage> createState() => _MusicPageState();
}

class _MusicPageState extends State<MusicPage> {
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  bool isPlay = false;
  bool isClick = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D0B1E),
      appBar: AppBar(
        backgroundColor: Color(0xFF0D0B1E),
        foregroundColor: Colors.white,
        title: Text(widget.music.avtor),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isClick = !isClick;
              });
            },
            icon: Icon(
              Icons.favorite,
              color: isClick ? Colors.red : Colors.grey,
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Center(
            child: Container(
              clipBehavior: Clip.antiAlias,
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
              ),
              child: Image.asset(widget.music.image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: 25),
          Text(
            widget.music.musicName,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            widget.music.avtor,
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
          Container(
            child: Column(
              children: [
                Slider(
                  min: 0,
                  max: duration.inSeconds.toDouble(),
                  activeColor: Colors.deepPurple,
                  value: position.inSeconds.toDouble(),
                  onChanged: (value) async {},
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatTime(position),
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        formatTime(duration),
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.shuffle, color: Colors.white, size: 28),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.skip_previous_outlined,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      isPlay = !isPlay;
                    });
                  },
                  icon: Icon(
                    isPlay ? Icons.pause : Icons.play_arrow,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.skip_next_outlined,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.repeat_sharp, color: Colors.white, size: 28),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
