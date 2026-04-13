import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:MusicPlayer/models/music.dart';
import 'package:MusicPlayer/pages/music_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MusicModel> musics = [
    MusicModel(
      image: "assets/images/img.png",
      musicName: "Камин",
      avtor: "EMIN feat. JONY",
    ),
    MusicModel(
      image: "assets/images/img_1.png",
      musicName: "Fairytale",
      avtor: "Alexander Rybak",
    ),
    MusicModel(
      image: "assets/images/img_2.png",
      musicName: "Diamonds",
      avtor: "Rihanna",
    ),
    MusicModel(
      image: "assets/images/img_3.png",
      musicName: "Hayrana",
      avtor: "Alisher Bayniyazov & Sevinch Ismoilova",
    ),
    MusicModel(
      image: "assets/images/img_4.png",
      musicName: "Soy Bo'yida",
      avtor: "King Macarella",
    ),
    MusicModel(
      image: "assets/images/img_5.png",
      musicName: "Sev mani",
      avtor: "Xojiakbar Ruzmetov",
    ),
    MusicModel(
      image: "assets/images/img_6.png",
      musicName: "Odamlar nima deydi ?",
      avtor: "Konsta & Timur Alixonov",
    ),
    MusicModel(
      image: "assets/images/img_7.png",
      musicName: "Öldüm De Uyandım",
      avtor: "Gökhan Kırdar",
    ),
    MusicModel(
      image: "assets/images/img_8.png",
      musicName: "Yomg'ir ",
      avtor: "Yorqinxo'ja Umarov",
    ),
    MusicModel(
      image: "assets/images/img_9.png",
      musicName: "Колыбельная",
      avtor: "Rauf & Faik",
    ),
    MusicModel(
      image: "assets/images/img_10.png",
      musicName: "Детство",
      avtor: "Юрий Шатунов",
    ),
  ];

  List<MusicModel> musicsOriginal = [
    MusicModel(
      image: "assets/images/img.png",
      musicName: "Камин",
      avtor: "EMIN feat. JONY",
    ),
    MusicModel(
      image: "assets/images/img_1.png",
      musicName: "Fairytale",
      avtor: "Alexander Rybak",
    ),
    MusicModel(
      image: "assets/images/img_2.png",
      musicName: "Diamonds",
      avtor: "Rihanna",
    ),
    MusicModel(
      image: "assets/images/img_3.png",
      musicName: "Hayrana",
      avtor: "Alisher Bayniyazov & Sevinch Ismoilova",
    ),
    MusicModel(
      image: "assets/images/img_4.png",
      musicName: "Soy Bo'yida",
      avtor: "King Macarella",
    ),
    MusicModel(
      image: "assets/images/img_5.png",
      musicName: "Sev mani",
      avtor: "Xojiakbar Ruzmetov",
    ),
    MusicModel(
      image: "assets/images/img_6.png",
      musicName: "Odamlar nima deydi ?",
      avtor: "Konsta & Timur Alixonov",
    ),
    MusicModel(
      image: "assets/images/img_7.png",
      musicName: "Öldüm De Uyandım",
      avtor: "Gökhan Kırdar",
    ),
    MusicModel(
      image: "assets/images/img_8.png",
      musicName: "Yomg'ir ",
      avtor: "Yorqinxo'ja Umarov",
    ),
    MusicModel(
      image: "assets/images/img_9.png",
      musicName: "Колыбельная",
      avtor: "Rauf & Faik",
    ),
    MusicModel(
      image: "assets/images/img_10.png",
      musicName: "Детство",
      avtor: "Юрий Шатунов",
    ),
  ];

  MusicModel? recentlyDeleted;
  int? recentlyIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D0B1E),
      appBar: AppBar(
        backgroundColor: Color(0xFF0D0B1E),
        title: Text("Music Player"),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                musics = List.from(musicsOriginal);
              });
            },
            icon: Icon(Icons.restart_alt_outlined),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
        ],
      ),
      body: ReorderableListView.builder(
        proxyDecorator: (child, index, animation) {
          return Padding(
            padding: const EdgeInsets.all(5.0),
            child: Material(
              color: Colors.grey.withOpacity(0.5),
              borderRadius: BorderRadius.circular(15),
              child: child,
            ),
          );
        },
        itemBuilder: (context, index) {
          MusicModel musicModel = musics[index];
          return Dismissible(
            confirmDismiss: (direction) async {
              recentlyDeleted = musicModel;
              recentlyIndex = index;
              return true;
            },
            onDismissed: (direction) {
              setState(() {
                musics.removeAt(index);
              });
            },
            key: ValueKey(musicModel),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MusicPage(music: musicModel),
                  ),
                );
              },
              child: Card(
                color: Colors.grey.withOpacity(0.3),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Row(
                    children: [
                      Container(
                        key: ValueKey(musicModel),
                        width: 90,
                        height: 90,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(musicModel.image),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            musicModel.musicName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            musicModel.avtor,
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        itemCount: musics.length,
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            MusicModel musiqa = musics.removeAt(oldIndex);
            musics.insert(newIndex, musiqa);
          });
        },
      ),
    );
  }
}
