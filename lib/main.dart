import 'package:flutter/material.dart';

import 'model/product_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Table',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.tealAccent),
        useMaterial3: true,
      ),
      home: MyHomePage(title: 'Flutter Table'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(title),
        ),
        body: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: <Widget>[
              Text(
                'Table Widget Example ',
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
              SizedBox(
                height: 10,
              ),
              SingleChildScrollView(
                  scrollDirection: Axis.horizontal, child: TableExample()),
            ],
          ),
        ));
  }
}

class TableExample extends StatelessWidget {
  final List<ProductModel> productList = [
    const ProductModel(
      id: 1,
      title: "Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops",
      price: 109.95,
      description:
          "Your perfect pack for everyday use and walks in the forest. Stash your laptop (up to 15 inches) in the padded sleeve, your everyday",
      category: "men's clothing",
      image: "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png",
      rating: RatingModel(
        rate: 3.9,
        count: 120,
      ),
    ),
    const ProductModel(
      id: 2,
      title: "Mens Casual Premium Slim Fit T-Shirts",
      price: 22.3,
      description:
          "Slim-fitting style, contrast raglan long sleeve, three-button henley placket, light weight & soft fabric for breathable and comfortable wearing.",
      category: "men's clothing",
      image:
          "https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_t.png",
      rating: RatingModel(
        rate: 4.1,
        count: 259,
      ),
    ),
    const ProductModel(
      id: 3,
      title: "Mens Cotton Jacket",
      price: 55.99,
      description:
          "great outerwear jackets for Spring/Autumn/Winter, suitable for many occasions...",
      category: "men's clothing",
      image: "https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_t.png",
      rating: RatingModel(
        rate: 4.7,
        count: 500,
      ),
    ),
  ];

  TableExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.black54),
      columnWidths: const {
        0: IntrinsicColumnWidth(),
        1: FixedColumnWidth(120),
        2: IntrinsicColumnWidth(),
        3: IntrinsicColumnWidth(),
        4: FixedColumnWidth(200),
        5: IntrinsicColumnWidth(),
        6: IntrinsicColumnWidth(),
      },
      children: [
        TableRow(
            decoration: BoxDecoration(color: Colors.tealAccent),
            children: [
              textWidget("S.No."),
              textWidget("Title"),
              textWidget("Image"),
              textWidget("Price"),
              textWidget("Description"),
              textWidget("Category"),
              textWidget("Rating"),
            ]),
        ...productList.asMap().entries.map((item) {
          int index = item.key;
          ProductModel product = item.value;

          return TableRow(
              decoration: BoxDecoration(
                  color: index % 2 == 0 ? Colors.white : Colors.grey.shade100),
              children: [
                textWidget("${index + 1}"),
                textWidget(product.title ?? ''),
                imageWidget(product.image ?? ''),
                textWidget((product.price ?? 0).toString()),
                textWidget(product.description ?? ''),
                textWidget(product.category ?? ''),
                textWidget((product.rating?.rate ?? 0).toString()),
              ]);
        })
      ],
    );
  }

  Widget textWidget(String title, {Color color = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: TextStyle(
          color: color,
          fontSize: 15,
        ),
      ),
    );
  }

  Widget imageWidget(String url) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.network(
        url,
        errorBuilder: (context, _, __) => const Text('No Image Found'),
        width: 60,
        height: 60,
      ),
    );
  }
}
