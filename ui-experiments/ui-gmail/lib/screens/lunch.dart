import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/messages.dart';
import 'dart:math';

class App extends StatefulWidget {
  final String title;
  const App({super.key, required this.title});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        elevation: 12.0,
        backgroundColor: Colors.red,
        actions: [Icon(Icons.search)],
      ),
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return ListTile(
            shape: Border(bottom: BorderSide(width: 0.4, color: Colors.grey)),
            isThreeLine: true,

            title: Text(messages[index]['title']!),
            subtitle: Text(
              messages[index]['body']!,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            leading: CircleAvatar(
              backgroundColor: Colors
                  .primaries[Random().nextInt(Colors.primaries.length)]
                  .shade200,

              child: Text('A'),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  TimeOfDay.fromDateTime(
                    DateTime.parse(messages[index]["date"].toString()),
                  ).format(context),
                ),
                Icon(Icons.star_border_outlined),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        backgroundColor: Colors.red,
        child: Icon(Icons.edit),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text(
                'Gmail',
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            ),
            Divider(height: 5),
            ListTile(
              leading: Icon(Icons.all_inbox),
              title: Text('All inboxes'),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.inbox), title: Text('Primary')),
            Divider(),
            ListTile(leading: Icon(Icons.group), title: Text("Social")),
            Divider(),
            ListTile(
              leading: Icon(Icons.discount),
              title: Text('Promotions'),
              trailing: Chip(
                label: Text("+99 new"),
                backgroundColor: Colors.green,
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.star_border_outlined),
              title: Text("Shared"),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.access_time), title: Text('Snoozed')),
            ListTile(
              leading: Icon(Icons.label_important_outline),
              title: Text("Important"),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.send), title: Text("Send")),
            ListTile(
              leading: Icon(Icons.schedule_send_outlined),
              title: Text('Shedule'),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.outbox_outlined),
              title: Text("Outbox"),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.inbox),
              title: Text("drafts"),
              trailing: Text('+99'),
            ),
            ListTile(
              leading: Icon(Icons.mail_outline),
              title: Text('All mail'),
            ),
            Divider(),
            ListTile(leading: Icon(Icons.info_outline), title: Text("Spam")),
            ListTile(
              leading: Icon(Icons.delete_outlined),
              title: Text('Trash'),
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}
