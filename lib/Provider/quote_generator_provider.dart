import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:random_quote/Model/quote_generator.dart';
class QuoteGeneratorProvider  with ChangeNotifier{

  final List<QuoteGenerator> _quotes = [
    QuoteGenerator(id: '1', text: 'The only Way to do great work is to love what you do', author: 'Steve Jobs'),
    QuoteGenerator(id: '2', text: 'Success is not a final, failure is not fatal.', author: 'Winston Churchill'),
    QuoteGenerator(id: '3', text: 'Ideas are easy, implementation is hard', author: 'Guy Kawasaki'),
    QuoteGenerator(id: '4', text: 'Believe you can and you are halfway there.', author: 'Theodore Roosevelt'),
    QuoteGenerator(id: '5', text: 'Stay hungry, stay foolish.', author: 'Steve Jobs')

  ];

  QuoteGenerator? _currentQuote;
  QuoteGeneratorProvider (){
    _currentQuote = _quotes[0];
  }
  QuoteGenerator get currentQuote => _currentQuote!;

  void generateRandomQuote(){

    _currentQuote = _quotes[Random().nextInt(_quotes.length)];
    notifyListeners();
  }
}