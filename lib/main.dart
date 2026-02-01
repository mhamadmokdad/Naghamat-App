// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MusicWidget());
}

class MusicWidget extends StatelessWidget {
  const MusicWidget({super.key});

  @override
  Widget build(BuildContext context) {
   
    void playMusic(int x) {
      final player = AudioPlayer();
      player.play(AssetSource('music-$x.mp3'));
    }
  Widget buttonMusic(String buttonname,int x,Color color){
    return Expanded(
                child: ElevatedButton(
                  onPressed: () {
 
                    //ADD Here the audio player code
                    playMusic(x);

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),

                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.music_note,

                        size: 30,
                        color: Colors.deepPurple,
                      ),
                      SizedBox(width: 10),
                      Text(
                        buttonname,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ),
              );
  }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.deepPurple[600],
          title: Text(
            'Naghamat',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        body: Center(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            //we put the button in the center of the screen by using column property mainAxisAlignment
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buttonMusic("Samsung Galaxy",1,Colors.white),
              Divider(
                height: 0,
                color: Colors.purple,
              ),
      
              //2
              buttonMusic("Samsung S2",2,Colors.white),
                      Divider(
                height: 0,
                color: Colors.purple,
              ),
              //3
             buttonMusic("Samsung S5",3,Colors.white),
              //4
                      Divider(
                height: 0,
                color: Colors.purple,
              ),
              buttonMusic("Samsung S7",4,Colors.white),
              //5
                      Divider(
                height: 0,
                color: Colors.purple,
              ),
             buttonMusic("iPhone 15",5,Colors.white),
                      Divider(
                height: 0,
                color: Colors.purple,
              ),
              buttonMusic("Nokia",6,Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
