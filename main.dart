import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme:  ThemeData(
          primarySwatch: Colors.blue
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

            //profile picture
            Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    width: 4
                ),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5)
                  )
                ],
            ),
          child: ClipOval(
          child: Image.network('https://lh3.googleusercontent.com/a/ACg8ocJEPU4pQ6tYG_bFFBO72U4VJcFDkwteEmgHF08k8gTLGqs-Fe44=s288-c-no',
          width: 150,
          height: 150,
          fit: BoxFit.cover,)
        ),
      ),
              //NAME
              SizedBox(height: 20),
              Text('Erwin Jacaba',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color:Colors.black87,

                ),
              ),

              //About me Section

              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius : BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 3)

                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('About Me',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('I am Erwin Jacaba, 21 years old. I lived in Malabon City. Currrently, I am 3rd college student at Global Reciprocal Colleges taking the course of Bachelor of Science in Information Technology',
                    style:TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),

              )
          ],
        )
      ),
    );
  }
}

