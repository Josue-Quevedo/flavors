import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String apiResponse = "Loading...";
  String envName = dotenv.env['ENV_NAME'] ?? "Unknown";
  String apiUrl = dotenv.env['API_URL'] ?? "";

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        setState(() {
          apiResponse = response.body;
        });
      } else {
        setState(() {
          apiResponse = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        apiResponse = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(envName),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Text(
            apiResponse,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
