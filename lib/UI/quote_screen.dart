import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_quote/Provider/quote_generator_provider.dart';

class QuoteScreen extends StatelessWidget {
  const QuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quotes = Provider.of<QuoteGeneratorProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Random Quote Generator",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 40,
                  horizontal: 20,
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.format_quote,
                      size: 50,
                      color: Colors.deepPurple,
                    ),
                    SizedBox(height: 15),
                    Text(
                      quotes.currentQuote.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "${quotes.currentQuote.author}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 50,),
            ElevatedButton.icon(onPressed: () => quotes.generateRandomQuote(),
                icon: Icon(Icons.autorenew),
                label: Text("New Quote", style: TextStyle(fontSize: 18),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)
              ),
            )
          ],
        ),
      ),
    );
  }
}
