import 'package:flutter/material.dart';
import 'dart:math';
void main()
{
  runApp(Pro3());
}

class Pro3 extends StatefulWidget{
  const Pro3({super.key});

  @override
  State<Pro3> createState() => _Pro3State();
    
  }

  class _Pro3State extends State<Pro3>{
    int currentIndex = 0;
    final List<Map<String,String>> _quotes =[
      {
        "quote":"“Be yourself; everyone else is already taken.”",
        "author":"― Oscar Wilde",
      },

      {
        "quote":"“I'm selfish, impatient and a little insecure. I make mistakes, I am out of control and at times hard to handle. But if you can't handle me at my worst, then you sure as hell don't deserve me at my best.”",
        "author":"― Marilyn Monroe",
      },

      {
        "quote":"“So many books, so little time.”",
        "author":"― Frank Zappa",
      },

      {
        "quote":"“Two things are infinite: the universe and human stupidity; and I'm not sure about the universe.”",
        "author":"― Albert Einstein",
      },

      {
        "quote":"“A room without books is like a body without a soul.”",
        "author":"― Marcus Tullius Cicero",
      },

      {
        "quote":"“Be who you are and say what you feel, because those who mind don't matter, and those who matter don't mind.”",
        "author":"― Bernard M. Baruch",
      },

      {
        "quote":"“You've gotta dance like there's nobody watching, Love like you'll never be hurt, Sing like there's nobody listening, And live like it's heaven on earth.”",
        "author":"― William W. Purkey",
      },

      {
        "quote":"“You know you're in love when you can't fall asleep because reality is finally better than your dreams.”",
        "author":"― Dr. Seuss",
      },
    ];
    var random = Random();

    @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(backgroundColor:const Color.fromRGBO(203, 235, 245,2),
        appBar: AppBar(title: Text("quotation", style: TextStyle(fontSize:32, fontFamily:"Damion"),),backgroundColor:  Color.fromRGBO(26, 131, 204, 02)),
        body:
        
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // centers vertically
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 35,right:35,bottom:20),
                    child: Text(_quotes[currentIndex]["quote"]!, style: TextStyle(fontFamily: "Caveat",fontSize: 32,fontWeight:FontWeight.bold),textAlign:TextAlign.center,),
                  ),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 35,right: 35, bottom: 30),
                    child: Text(_quotes[currentIndex]["author"]!, style: TextStyle(fontFamily: "Damion",fontSize: 24,fontWeight:FontWeight.w500),textAlign: TextAlign.center,),
                  ),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(
                    style:ElevatedButton.styleFrom(
                      backgroundColor:Color.fromARGB(255, 0, 0, 0),
                      foregroundColor: Color.fromARGB(255, 255, 255, 255),
                       
                    ),
                    onPressed:(){
                    setState(() {
                      currentIndex = random.nextInt(_quotes.length);
                    });
                  }, child: Text("Next Quotes",style:TextStyle(fontSize: 24),))
                ],
              )
            ],
            
          ),
        ),
        
      ),
    );
  }
}

 


 