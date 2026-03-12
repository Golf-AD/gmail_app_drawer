import 'package:flutter/material.dart';
import 'model/email_model.dart';

class InboxPage extends StatefulWidget {
  @override
  _InboxPageState createState() => _InboxPageState();
}

class _InboxPageState extends State<InboxPage> {
  final List<Email> emails = [
    Email(sender: 'AAA', subject: 'Meeting Tomorrow', body: 'Hey, let\'s discuss the upcoming meeting…',),
    Email(sender: 'BBB', subject: 'Flutter Agenda', body: 'Prepare information for KickStart',),
    Email(sender: 'CCC', subject: 'Project Tracking', body: 'Update data and process',),
    Email(sender: 'DDD', subject: 'Software and Hardware Device', body: 'Update and Check Device',),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Inbox'),
        foregroundColor: Colors.white.withOpacity(0.6),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: emails.length,      
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(emails[index].subject[0]),
              backgroundColor: Colors.deepOrange,
              //child: Text(emails[index].subject),
            ),
            title: Text(emails[index].sender),
            subtitle: Text(emails[index].body),
            trailing: IconButton(  
              icon: Icon(
                emails[index].isFavorite ? Icons.star :Icons.star_border,
              ),
              onPressed: () {
                // Toggle favorite status
                setState(() {
                  emails[index].isFavorite = !emails[index].isFavorite;
                });
              },
            ),
          );
        },
      ),
    );
  }
}