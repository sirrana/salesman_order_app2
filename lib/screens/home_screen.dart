import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController shopController =
      TextEditingController();


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Salesman Order"
        ),
      ),


      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: shopController,

              decoration: const InputDecoration(

                labelText: "দোকানের নাম",

                border: OutlineInputBorder(),

              ),

            ),


            const SizedBox(height:20),


            ElevatedButton(

              onPressed: () {

                if(shopController.text.isNotEmpty){

                  ScaffoldMessenger.of(context)
                  .showSnackBar(

                    SnackBar(

                      content: Text(
                        "${shopController.text} Selected"
                      ),

                    ),

                  );

                }

              },


              child: const Text(
                "Start Order"
              ),

            )

          ],

        ),

      ),

    );

  }

}