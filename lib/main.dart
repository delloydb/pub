import 'package:flutter/material.dart';
import 'quote.dart';

void main() {
  runApp(const MaterialApp(home: QuoteList()));
}

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {
  List<Quote> quotes = [
    Quote(text: 'I have a dream" by Martin L', author: 'JOHN BREE'),
    Quote(text: 'To be or not to be', author: 'William Shakespeare'),
    Quote(text: 'Fear itself', author: 'Franklin D. Roosevelt'),
    Quote(text: 'Life happens when you are busy', author: 'Allen'),
    Quote(text: 'One giant leap for mankind', author: 'Neil Armstrong'),
  ];

  Widget quoteTemplate(Quote quote) {
    return Card(
      margin: const EdgeInsets.all(12.0),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              quote.text,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 18.0,
              ),
            ),
            const SizedBox(height: 10.0),
            Text(
              quote.author,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14.0,
              ),
            ),
            const SizedBox(height: 10.0),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  quotes.remove(quote);
                });
              },
              icon: const Icon(Icons.delete, color: Colors.red),
              label: const Text(
                'Delete Quote',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Awesome Quotes'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: quotes.map((quote) => quoteTemplate(quote)).toList(),
      ),
    );
  }
}
