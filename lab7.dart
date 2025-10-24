import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() async {
  print('Lab 7\n');

  await partA();
  await partB();
  await partC();
  await partD();
  await partE();
}

Future<void> partA() async {
  print('\npart A:');

  try {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(url);

    var data = jsonDecode(response.body);
    print('First post title: ${data[0]['title']}');

    print('\nAll Post Titles:');
    for (var post in data.take(5)) {
      print('- ${post['title']}');
    }
  } catch (e) {
    print('Error: $e');
  }
}

Future<void> partB() async {
  print('\npart B:');

  print('Loading data...');
  await Future.delayed(Duration(seconds: 2)); 

  try {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/postsX');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      print('Data loaded successfully!');
    } else {
      print('Failed with status: ${response.statusCode}');
      print('Retrying...');
      await partA();
    }
  } catch (e) {
    print('❌ Error fetching data: $e');
    print('Retrying...');
    await partA();
  }
}

Future<void> partC() async {
  print('\npart C:');

  var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
  var response = await http.get(url);
  var data = jsonDecode(response.body);

  print('\nTap simulation: Choose a post number (1-5):');
  int choice = 1; 
  var post = data[choice - 1];

  print('\nNavigating to Details Screen...');
  print('Title: ${post['title']}');
  print('Body: ${post['body']}');

  print('\nPress Back (simulated)... returning to list view.');
}

Future<void> partD() async {
  print('\npart D:');
  var title = 'New Post Title';
  var body = 'This is a test body from DartPad';

  var url = Uri.parse('https://reqres.in/api/posts');
  var response = await http.post(
    url,
    body: {'title': title, 'body': body},
  );

  if (response.statusCode == 201 || response.statusCode == 200) {
    print('Post submitted successfully!');
    print('Response: ${response.body}');
  } else {
    print('Failed to submit post. Status: ${response.statusCode}');
  }
}

Future<void> partE() async {
  print('\npart E:');

  var date = '2025-01-01';
  var currency = 'RUB';

  var url = Uri.parse(
      'https://cbu.uz/ru/arkhiv-kursov-valyut/json/$currency/$date/');
  print('Fetching rates from: $url');

  try {
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print('\nCurrency Data:');
      for (var item in data) {
        print(
            '${item['CcyNm_RU']} (${item['Ccy']}): ${item['Rate']} UZS on ${item['Date']}');
      }
    } else {
      print('Error: ${response.statusCode}');
    }
  } catch (e) {
    print('Failed to fetch currency data: $e');
  }
}
