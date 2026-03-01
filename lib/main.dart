import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const GiuocoApp());
}

class GiuocoApp extends StatelessWidget {
  const GiuocoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Giuoco',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Fortis'teki mock datalarımızı hazır dolduruyoruz
  final TextEditingController _emailController = TextEditingController(text: "admin@fortis.com");
  final TextEditingController _passwordController = TextEditingController(text: "123456");
  final Dio _dio = Dio();
  
  String _resultMessage = "Henüz giriş yapılmadı.";
  bool _isLoading = false;

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _resultMessage = "Bağlanıyor...";
    });

    try {
      // Mac Desktop veya iOS Simulator için localhost
      const String apiUrl = "http://localhost:5199/api/auth/login"; 
      
      final response = await _dio.post(
        apiUrl,
        data: {
          "email": _emailController.text,
          "password": _passwordController.text,
        },
      );
      
      setState(() {
        // BFF'in döndüğü SessionID'yi yakalıyoruz
        _resultMessage = "BAŞARILI!\nSession ID: ${response.data['sessionId']}";
      });
    } catch (e) {
      setState(() {
        _resultMessage = "HATA: $e";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Giuoco - İlk Temas")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "E-posta"),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Şifre"),
            ),
            const SizedBox(height: 32),
            _isLoading 
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _login,
                    child: const Text("BFF'e Bağlan (Login)"),
                  ),
            const SizedBox(height: 32),
            Text(
              _resultMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}