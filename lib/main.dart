import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'myapp 2.9',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'myapp 2.9'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;
  Widget priceTextField()
  {
    return TextField(
      controller: price,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
      labelText: "price per item",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly
      ],
    );
  }
  Widget amountTextField()
  {
    return TextField(
      controller: amount,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
      labelText: "amount of items",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly
      ],
    );
  }

 Widget calculateButton() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: ElevatedButton(
      onPressed: () {
        if (price.text.isNotEmpty && amount.text.isNotEmpty) {
          setState(() {
            _total = double.parse(price.text) * double.parse(amount.text);
            _change = 0;
          });
        }
      },
      child: Text("Calculate Total"),
    ), // ElevatedButton
  ); // Padding
}

  Widget receiveMoneyTextField()
  {
    return TextField(
      controller: change,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
      labelText: "get money",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly
      ],
    );
  }
  Widget changeCalculateButton()
  {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          double money = double.tryParse(change.text) ?? 0;
          if (money >= _total && _total > 0) {
            _change = money - _total;
          } else {
            _change = 0;
            ScaffoldMessenger.of(
  context,
).showSnackBar(SnackBar(content: Text("money is not enough")));
          }
        });
      }, child: Text("Calculate Change"));
  }

  Widget showTotalText() {
    return Text("total : $_total Baht");
  }

  Widget showChangeText() {
    return Text("Change : $_change Baht");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'myapp 2.9',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 8),
            priceTextField(),
            SizedBox(height: 8),
            amountTextField(),
            SizedBox(height: 8),
            calculateButton(),
            SizedBox(height: 8),
            showTotalText(),
            SizedBox(height: 8),
            receiveMoneyTextField(),
            SizedBox(height: 8),
            changeCalculateButton(),
            SizedBox(height: 8),
            showChangeText(),
            SizedBox(height: 8),

            
          

          ],
        ),
      ),
    );
  }
}
