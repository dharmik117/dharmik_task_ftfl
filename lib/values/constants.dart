import 'package:flutter/material.dart';

class AppConstants {
  static const Map<String, List<String>> complimentIdeas = {
    'Sweet': [
      'Your smile is absolutely contagious.',
      'You seem like someone who really cares about others.',
      'There is a really warm energy about your profile.',
    ],
    'Playful': [
      'I bet I could beat you in Mario Kart.',
      'Are you always this much trouble?',
      'You look like you know where to find the best pizza.',
    ],
    'Admiring': [
      'I really admire how driven you seem about your work.',
      'Your ambition is honestly inspiring.',
      'It\'s rare to see someone so genuine in how they present themselves.',
      'You clearly have a great eye for the things you love.',
      'The way you talk about your passions is really attractive.',
      'I respect someone who knows exactly what they want.',
    ],
    'Flirty': [
      'I was going to say something smooth, but I got distracted by your photos.',
      'You definitely have the best profile I\'ve seen all day.',
      'I\'d love to get to know the person behind that smile.',
    ],
  };

  static const List<Map<String, String>> chats = [
    {
      'name': 'Aanya',
      'age': '25',
      'match': '92%',
      'time': '2m',
      'msg': 'Can\'t wait to see you tonight at the...',
      'img': 'women/4.jpg',
    },
    {
      'name': 'Jordan',
      'age': '27',
      'match': '88%',
      'time': 'Now',
      'msg': 'Can\'t wait to see you tonight at the...',
      'img': 'men/3.jpg',
    },
    {
      'name': 'Marcus',
      'age': '29',
      'match': '75%',
      'time': '1h',
      'msg': 'Can\'t wait to see you tonight at the...',
      'img': 'men/4.jpg',
    },
    {
      'name': 'Elena',
      'age': '23',
      'match': '95%',
      'time': '3h',
      'msg': 'Can\'t wait to see you tonight at the...',
      'img': 'women/5.jpg',
    },
    {
      'name': 'Rohan',
      'age': '26',
      'match': '81%',
      'time': 'Yesterday',
      'msg': 'Can\'t wait to see you tonight at the...',
      'img': 'men/5.jpg',
    },
  ];

  static const List<Map<String, dynamic>> matches = [
    {
      'name': 'Sarah',
      'img': 'women/1.jpg',
      'badge': 'NEW',
      'badgeColor': const Color(0xFFC03956),
    },
    {
      'name': 'Ariya',
      'img': 'women/2.jpg',
      'badge': '🎁',
      'badgeColor': Colors.amber,
    },
    {'name': 'Liam', 'img': 'men/1.jpg'},
    {
      'name': 'Chloe',
      'img': 'women/3.jpg',
      'badge': '💌',
      'badgeColor': const Color(0xFFC03956),
    },
    {'name': 'Dev', 'img': 'men/2.jpg'},
  ];

  static const List<String> filters = [
    'All',
    'Unread',
    'Online',
    'Nearby',
    'Date Now',
  ];

  static const List<String> notificationFilters = [
    'Likes & roses',
    'Matches',
    'Gifts',
    'Dates',
  ];

  static const List<Map<String, dynamic>> notificationsData = [
    {
      'img': 'men/6.jpg',
      'badge': '🌹',
      'badgeColor': Color(0xFFFC03956),
      'name': 'Dev, 27 ',
      'action': 'sent you a Rose',
      'boldAction': null,
      'quote': '"Your trekking photos sold me – let\'s swap trail stories."',
      'time': '12 min ago',
      'buttonText': 'View profile',
      'isUnread': true,
    },
    {
      'img': 'men/7.jpg',
      'badge': '💬',
      'badgeColor': Colors.orangeAccent,
      'name': 'Arjun, 28 ',
      'action': 'complimented your ',
      'boldAction': 'About',
      'quote': '"Equally driven and equally curious – that line got me."',
      'time': '3 h ago',
      'buttonText': null,
      'isUnread': false,
    },
    {
      'img': 'women/6.jpg',
      'badge': '🤝',
      'badgeColor': Colors.green,
      'name': 'It\'s a match with ',
      'boldAction': 'Aanya, 25',
      'action': null,
      'quote': 'You both liked each other. Say hello before the spark fades.',
      'time': '40 min ago',
      'buttonText': 'Send a message',
      'isUnread': true,
    },
    {
      'img': 'women/7.jpg',
      'badge': '💬',
      'badgeColor': Color(0xfffc03956),
      'name': 'Elena, 23 ',
      'action': 'sent you a message',
      'boldAction': null,
      'quote': '"Haha okay that café pick was elite. When are you free?"',
      'time': '1 h ago',
      'buttonText': null,
      'isUnread': true,
    },
    {
      'img': 'men/8.jpg',
      'icon': Icons.calendar_today_outlined,
      'name': 'Kabir',
      'action': ' approved your date request',
      'boldAction': null,
      'quote': 'Coffee at Blue Tokai · Today, 7:00 PM · Koregaon Park',
      'time': '2 h ago',
      'buttonText': 'Open chat',
      'isUnread': true,
    },
  ];
}
