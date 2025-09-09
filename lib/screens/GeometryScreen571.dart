import 'package:flutter/material.dart';

class GeometryScreen571 extends StatefulWidget {
  const GeometryScreen571({Key? key}) : super(key: key);

  @override
  _GeometryScreen571State createState() => _GeometryScreen571State();
}

class _GeometryScreen571State extends State<GeometryScreen571> {
  final List<Item> items = [
    Item(
      header: 'משפחת המרובעים',
      body: 'הטקסט שמופיע כשפותחים את משפחת המרובעים',
    ),
    Item(
      header: 'משפחת המשולשים',
      body: 'הטקסט שמופיע כשפותחים את משפחת המשולשים',
    ),
    Item(
      header: 'זוויות או לא להיות',
      body: 'הטקסט שמופיע כשפותחים זוויות או לא להיות',
    ),
    Item(
      header: 'מעגלים מעגלים',
      body: 'הטקסט שמופיע כשפותחים מעגלים מעגלים',
    ),
    Item(
      header: 'טכניקות פתרון',
      body: 'הטקסט שמופיע כשפותחים טכניקות פתרון',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('גיאומטריה - שאלה מספר 4'),
      ),
      body: SingleChildScrollView(
        child: ExpansionPanelList.radio(
          children: items.map<ExpansionPanelRadio>((Item item) {
            return ExpansionPanelRadio(
              value: item.header,
              headerBuilder: (context, isExpanded) {
                return ListTile(
                  title: Text(item.header),
                );
              },
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(item.body),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class Item {
  final String header;
  final String body;

  Item({required this.header, required this.body});
}
