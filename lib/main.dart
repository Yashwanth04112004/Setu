import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: Colors.green.shade700,
            foregroundColor: Colors.white,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/role': (context) => const RoleSelectionScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/forgot': (context) => const ForgotPasswordScreen(),
        '/producerDashboard': (context) => const ProducerDashboardScreen(),
        '/customerHome': (context) => const CustomerHomeScreen(),
        '/adminDashboard': (context) => const AdminDashboardScreen(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

// SplashScreen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool('onboarding_seen') ?? false;
    await Future.delayed(const Duration(milliseconds: 800));
    if (!seen) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/onboarding');
      return;
    }
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/role');
      return;
    }
    final snap = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    final role = snap.data()?['role'] as String?;
    if (!mounted) return;
    switch (role) {
      case 'producer':
        Navigator.pushReplacementNamed(context, '/producerDashboard');
        break;
      case 'customer':
        Navigator.pushReplacementNamed(context, '/customerHome');
        break;
      case 'admin':
        Navigator.pushReplacementNamed(context, '/adminDashboard');
        break;
      default:
        Navigator.pushReplacementNamed(context, '/role');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade300,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.eco,
                  size: 96,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'EcoConnect',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Connecting Natural Waste Producers with Industries',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// OnboardingScreen
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  final _pages = const [
    _OnboardPage(
      title: 'Reduce Waste, Increase Value',
      description: 'Learn how circular economy turns natural waste into resources.',
      icon: Icons.recycling,
    ),
    _OnboardPage(
      title: 'Connect Producers & Industries',
      description: 'Producers list waste; industries browse and request directly.',
      icon: Icons.handshake,
    ),
    _OnboardPage(
      title: 'Trust, Safety & Transparency',
      description: 'A digital marketplace with clear status and secure messaging.',
      icon: Icons.verified_user,
    ),
  ];

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/role');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _index = i),
                  children: _pages.map((page) => Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(page.icon, size: 96, color: Colors.white),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          page.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.description,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: List.generate(_pages.length, (i) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _index ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == _index ? Colors.white : Colors.white.withOpacity(0.5),
                          ),
                        );
                      }),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (_index == _pages.length - 1) {
                          _finish();
                        } else {
                          _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green.shade700,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                      child: Text(_index == _pages.length - 1 ? 'Get Started' : 'Next',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          TextButton(
            onPressed: _finish,
            child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}

class _OnboardPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  const _OnboardPage({required this.title, required this.description, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 96, color: Colors.green),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(description, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// RoleSelectionScreen
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});
  Future<void> _saveRole(BuildContext context, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_role', role);
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, '/signup');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                elevation: 8,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo and Title
                      Icon(
                        Icons.eco,
                        size: 64,
                        color: Colors.green.shade700,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Choose Your Role',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'How do you plan to use EcoConnect?',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),

                      // Producer Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _saveRole(context, 'producer'),
                          icon: const Icon(Icons.factory, size: 28),
                          label: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Producer / Dealer',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'List natural waste products for industries',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Customer Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _saveRole(context, 'customer'),
                          icon: const Icon(Icons.business, size: 28),
                          label: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Industry / Customer',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Browse and purchase natural waste materials',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'OR',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Already Have Account Section
                      Column(
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                              icon: const Icon(Icons.login),
                              label: const Text(
                                'Login to Your Account',
                                style: TextStyle(fontSize: 16),
                              ),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                side: BorderSide(color: Colors.green.shade700, width: 2),
                                foregroundColor: Colors.green.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// LoginScreen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  String? _error;
  bool _obscurePassword = true;

  // Email validation regex pattern
  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // Validate email format
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value)) {
      // Check for common typos
      if (value.contains('@') && value.contains('.')) {
        final domain = value.split('@').last;
        if (!domain.contains('gmail.com') && 
            !domain.contains('yahoo.com') && 
            !domain.contains('outlook.com') &&
            !domain.contains('hotmail.com')) {
          // Check if it's close to a common domain
          if ('gmail.com'.contains(domain) || domain.contains('gmail')) {
            return 'Did you mean gmail.com?';
          }
          if ('yahoo.com'.contains(domain) || domain.contains('yahoo')) {
            return 'Did you mean yahoo.com?';
          }
          if ('outlook.com'.contains(domain) || domain.contains('outlook')) {
            return 'Did you mean outlook.com?';
          }
        }
      }
      return 'Please enter a valid email address';
    }
    return null;
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() { _loading = true; _error = null; });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim().toLowerCase(),
        password: _password.text.trim(),
      );
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final role = (await FirebaseFirestore.instance.collection('users').doc(uid).get()).data()?['role'];
      if (!mounted) return;
      switch (role) {
        case 'producer':
          Navigator.pushReplacementNamed(context, '/producerDashboard');
          break;
        case 'customer':
          Navigator.pushReplacementNamed(context, '/customerHome');
          break;
        case 'admin':
          Navigator.pushReplacementNamed(context, '/adminDashboard');
          break;
        default:
          Navigator.pushReplacementNamed(context, '/role');
      }
    } on FirebaseAuthException catch (e) {
      setState(() { 
        _error = e.message; 
      });
    } finally {
      setState(() { _loading = false; });
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() { _loading = true; _error = null; });
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        forceCodeForRefreshToken: true, // Force re-authentication
      );
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        setState(() { _loading = false; });
        return; // User canceled the sign-in
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      
      // Check if user exists in Firestore, if not create new user
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).get();
      if (!userDoc.exists) {
        await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
          'name': userCredential.user!.displayName,
          'email': userCredential.user!.email,
          'phone': userCredential.user!.phoneNumber ?? '',
          'role': 'customer', // Default role
          'company': '',
          'createdAT': FieldValue.serverTimestamp(),
        });
      }

      if (!mounted) return;
      final role = (await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).get()).data()?['role'];
      switch (role) {
        case 'producer':
          Navigator.pushReplacementNamed(context, '/producerDashboard');
          break;
        case 'customer':
          Navigator.pushReplacementNamed(context, '/customerHome');
          break;
        case 'admin':
          Navigator.pushReplacementNamed(context, '/adminDashboard');
          break;
        default:
          Navigator.pushReplacementNamed(context, '/role');
      }
    } catch (e) {
      setState(() { 
        _error = 'Google Sign-In failed: ${e.toString()}'; 
      });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green.shade700, Colors.green.shade400, Colors.teal.shade300],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Card(
                elevation: 8,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.arrow_back_ios_new, color: Colors.green.shade700),
                          tooltip: 'Go Back',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Icon(Icons.eco, size: 64, color: Colors.green.shade700),
                      const SizedBox(height: 16),
                      const Text('Welcome Back!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
                      const SizedBox(height: 8),
                      Text('Login to EcoConnect', style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
                      const SizedBox(height: 32),
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: _validateEmail,
                        decoration: InputDecoration(labelText: 'Email', prefixIcon: const Icon(Icons.email_outlined), hintText: 'your.email@example.com'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _password,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Password is required';
                          if (value.length < 6) return 'Password must be at least 6 characters';
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outlined),
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
                        ),
                        onFieldSubmitted: (_) => _login(),
                      ),
                      const SizedBox(height: 12),
                      if (_error != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade200)),
                          child: Row(
                            children: [
                              Icon(Icons.error_outline, color: Colors.red.shade700),
                              const SizedBox(width: 8),
                              Expanded(child: Text(_error!, style: TextStyle(color: Colors.red.shade700, fontSize: 14))),
                            ],
                          ),
                        ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _login,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: _loading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white))) : const Text('Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('OR', style: TextStyle(color: Colors.grey.shade600))),
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                      ]),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _loading ? null : _signInWithGoogle,
                          icon: const Icon(Icons.g_mobiledata, size: 32, color: Colors.red),
                          label: const Text('Sign in with Google', style: TextStyle(fontSize: 16)),
                          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), side: BorderSide(color: Colors.grey.shade300)),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextButton(onPressed: () => Navigator.pushNamed(context, '/forgot'), child: const Text('Forgot password?')),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          const Text("Don't have an account?"),
                          TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(context, '/signup'),
                            child: const Text('Sign Up', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// SignupScreen
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _company = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  String? _error;
  String _role = 'customer';
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  // Email validation regex pattern
  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  // Validate email format
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value)) {
      // Check for common typos
      if (value.contains('@') && value.contains('.')) {
        final domain = value.split('@').last;
        if (!domain.contains('gmail.com') && 
            !domain.contains('yahoo.com') && 
            !domain.contains('outlook.com') &&
            !domain.contains('hotmail.com')) {
          // Check if it's close to a common domain
          if ('gmail.com'.contains(domain) || domain.contains('gmail')) {
            return 'Did you mean gmail.com?';
          }
          if ('yahoo.com'.contains(domain) || domain.contains('yahoo')) {
            return 'Did you mean yahoo.com?';
          }
          if ('outlook.com'.contains(domain) || domain.contains('outlook')) {
            return 'Did you mean outlook.com?';
          }
        }
      }
      return 'Please enter a valid email address (e.g., user@gmail.com)';
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _loadRole();
  }

  Future<void> _loadRole() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() { _role = prefs.getString('selected_role') ?? 'customer'; });
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_password.text.trim() != _confirm.text.trim()) {
      setState(() { _error = 'Passwords do not match'; });
      return;
    }
    setState(() { _loading = true; _error = null; });
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim().toLowerCase(),
        password: _password.text.trim(),
      );
      final uid = cred.user!.uid;
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': _name.text.trim(),
        'email': _email.text.trim().toLowerCase(),
        'phone': _phone.text.trim(),
        'role': _role,
        'company': _company.text.trim(),
        'createdAT': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      if (_role == 'producer') {
        Navigator.pushReplacementNamed(context, '/producerDashboard');
      } else {
        Navigator.pushReplacementNamed(context, '/customerHome');
      }
    } on FirebaseAuthException catch (e) {
      setState(() { _error = e.message; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  Future<void> _signUpWithGoogle() async {
    setState(() { _loading = true; _error = null; });
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        forceCodeForRefreshToken: true, // Force re-authentication
      );
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        setState(() { _loading = false; });
        return; // User canceled the sign-in
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      
      // Check if user exists in Firestore, if not create new user
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).get();
      if (!userDoc.exists) {
        await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
          'name': userCredential.user!.displayName,
          'email': userCredential.user!.email,
          'phone': userCredential.user!.phoneNumber ?? '',
          'role': _role,
          'company': '',
          'createdAT': FieldValue.serverTimestamp(),
        });
      }

      if (!mounted) return;
      if (_role == 'producer') {
        Navigator.pushReplacementNamed(context, '/producerDashboard');
      } else {
        Navigator.pushReplacementNamed(context, '/customerHome');
      }
    } catch (e) {
      setState(() { 
        _error = 'Google Sign-In failed: ${e.toString()}'; 
      });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    _company.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Logo and Title
                  Icon(
                    Icons.eco,
                    size: 64,
                    color: Colors.green.shade700,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Join EcoConnect Today',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Role Chip
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.badge_outlined, size: 18, color: Colors.green.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Signing up as: ${_role.toUpperCase()}',
                          style: TextStyle(
                            color: Colors.green.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Name Field
                  TextFormField(
                    controller: _name,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Email Field
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: _validateEmail,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                      hintText: 'your.email@example.com',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Phone Field
                  TextFormField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Phone number is required';
                      }
                      if (value.length < 10) {
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Company Field (Optional)
                  TextFormField(
                    controller: _company,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Company (Optional)',
                      prefixIcon: Icon(Icons.business_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Password Field
                  TextFormField(
                    controller: _password,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password Field
                  TextFormField(
                    controller: _confirm,
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _password.text.trim()) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      prefixIcon: const Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirm
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirm = !_obscureConfirm;
                          });
                        },
                      ),
                    ),
                    onFieldSubmitted: (_) => _signup(),
                  ),
                  const SizedBox(height: 20),

                  // Error Message
                  if (_error != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red.shade700),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _error!,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Signup Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _signup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Text(
                              'Create Account',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Divider
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey.shade300)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'OR',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey.shade300)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Google Sign-Up Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _loading ? null : _signUpWithGoogle,
                      icon: const Icon(Icons.g_mobiledata, size: 32, color: Colors.red),
                      label: const Text(
                        'Sign up with Google',
                        style: TextStyle(fontSize: 16),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account?'),
                      TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                        child: const Text(
                          'Login',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ForgotPasswordScreen
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _email = TextEditingController();
  String? _message;
  Future<void> _send() async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _email.text.trim());
      setState(() { _message = 'Reset link sent. Please check your email.'; });
    } on FirebaseAuthException catch (e) {
      setState(() { _message = e.message; });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot password')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(children: [
          TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _send, child: const Text('Send reset link')),
          if (_message != null) Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(_message!),
          ),
        ]),
      ),
    );
  }
}

// ProducerDashboardScreen
class ProducerDashboardScreen extends StatelessWidget {
  const ProducerDashboardScreen({super.key});

  Future<Map<String, int>> _counts() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final products = await FirebaseFirestore.instance.collection('producer').where('ownerId', isEqualTo: uid).get();
    final orders = await FirebaseFirestore.instance.collection('orders').where('producerId', isEqualTo: uid).get();
    final requests = await FirebaseFirestore.instance.collection('requestId').where('producerId', isEqualTo: uid).get();
    return {
      'products': products.size,
      'orders': orders.size,
      'requests': requests.size,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Producer Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/role', (_) => false);
              }
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade100,
            ],
          ),
        ),
        child: FutureBuilder<Map<String, int>>(
          future: _counts(),
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final c = snap.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),
                  // Welcome Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(Icons.dashboard, size: 40, color: Colors.green.shade700),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome Back!',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Manage your products and orders',
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Stats Section
                  const Text(
                    'Overview',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Wrap(spacing: 16, runSpacing: 16, children: [
                    _buildStatCard(context, 'Listings', c['products']!, Icons.inventory_2, Colors.blue),
                    _buildStatCard(context, 'Orders', c['orders']!, Icons.shopping_cart, Colors.orange),
                    _buildStatCard(context, 'Samples', c['requests']!, Icons.science, Colors.purple),
                  ]),
                  const SizedBox(height: 32),
                  
                  // Actions Section
                  const Text(
                    'Quick Actions',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    _buildActionButton(context, Icons.add_box, 'Add Product', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddProductScreen()))),
                    _buildActionButton(context, Icons.list, 'My Products', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MyProductsScreen()))),
                    _buildActionButton(context, Icons.receipt_long, 'Orders & Samples', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProducerOrdersScreen()))),
                    _buildActionButton(context, Icons.chat, 'Messages', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MessagesScreen()))),
                  ]),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, int value, IconData icon, Color color) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.45,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 28),
                  ),
                  Text(
                    '$value',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String label, VoidCallback onPressed) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.45,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 28),
        label: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title; final int value;
  const _StatCard({required this.title, required this.value});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('$value', style: const TextStyle(fontSize: 20)),
        ]),
      ),
    );
  }
}

// AddProductScreen
class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _name = TextEditingController();
  final _category = TextEditingController();
  final _description = TextEditingController();
  final _quantity = TextEditingController();
  final _price = TextEditingController();
  final _minOrder = TextEditingController();
  final _delivery = TextEditingController(text: 'Pickup, Delivery');
  XFile? _image;
  bool _saving = false;

  Future<void> _pickImage() async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() { _image = x; });
  }

  Future<void> _save() async {
    setState(() { _saving = true; });
    final uid = FirebaseAuth.instance.currentUser!.uid;
    String? imageUrl;
    if (_image != null) {
      final ref = FirebaseStorage.instance.ref('products/$uid/${DateTime.now().millisecondsSinceEpoch}.jpg');
      await ref.putData(await _image!.readAsBytes());
      imageUrl = await ref.getDownloadURL();
    }
    final doc = FirebaseFirestore.instance.collection('producer').doc();
    await doc.set({
      'productName': _name.text.trim(),
      'category': _category.text.trim(),
      'description': _description.text.trim(),
      'availableQuantity': int.tryParse(_quantity.text.trim()) ?? 0,
      'unitPrice': double.tryParse(_price.text.trim()) ?? 0,
      'minOrderQuantity': int.tryParse(_minOrder.text.trim()) ?? 1,
      'deliveryMethods': _delivery.text.split(',').map((e) => e.trim()).toList(),
      'imageUrl': imageUrl,
      'ownerId': uid,
      'createdAT': FieldValue.serverTimestamp(),
      'updatedAT': FieldValue.serverTimestamp(),
      'status': 'active',
    });
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _name, decoration: const InputDecoration(labelText: 'Product name')),
            TextField(controller: _category, decoration: const InputDecoration(labelText: 'Category')),
            TextField(controller: _description, decoration: const InputDecoration(labelText: 'Description')),
            TextField(controller: _quantity, decoration: const InputDecoration(labelText: 'Available quantity'), keyboardType: TextInputType.number),
            TextField(controller: _price, decoration: const InputDecoration(labelText: 'Unit price'), keyboardType: TextInputType.number),
            TextField(controller: _minOrder, decoration: const InputDecoration(labelText: 'Minimum order quantity'), keyboardType: TextInputType.number),
            TextField(controller: _delivery, decoration: const InputDecoration(labelText: 'Delivery options (comma separated)')),
            const SizedBox(height: 8),
            Row(children: [
              ElevatedButton(onPressed: _pickImage, child: const Text('Pick Image')),
              const SizedBox(width: 12),
              if (_image != null) const Text('Image selected')
            ]),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _saving ? null : _save, child: _saving ? const CircularProgressIndicator() : const Text('Save')),
          ],
        ),
      ),
    );
  }
}

// MyProductsScreen
class MyProductsScreen extends StatelessWidget {
  const MyProductsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final stream = FirebaseFirestore.instance.collection('producer').where('ownerId', isEqualTo: uid).snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('My products')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text('No products yet'));
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final d = docs[i].data();
              return ListTile(
                leading: d['imageUrl'] != null ? Image.network(d['imageUrl'], width: 56, height: 56, fit: BoxFit.cover) : const Icon(Icons.image_not_supported),
                title: Text(d['productName'] ?? ''),
                subtitle: Text('Price: ${d['unitPrice']}, Qty: ${d['availableQuantity']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => docs[i].reference.delete(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ProducerOrdersScreen
class ProducerOrdersScreen extends StatelessWidget {
  const ProducerOrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final orders = FirebaseFirestore.instance.collection('orders').where('producerId', isEqualTo: uid).snapshots();
    final samples = FirebaseFirestore.instance.collection('requestId').where('producerId', isEqualTo: uid).snapshots();
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('Orders & Samples'), bottom: const TabBar(tabs: [Tab(text: 'Orders'), Tab(text: 'Samples')])),
        body: TabBarView(children: [
          _OrdersList(stream: orders),
          _SamplesList(stream: samples),
        ]),
      ),
    );
  }
}

class _OrdersList extends StatelessWidget {
  final Stream<QuerySnapshot<Map<String, dynamic>>> stream;
  const _OrdersList({required this.stream});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: stream,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final docs = snap.data!.docs;
        if (docs.isEmpty) return const Center(child: Text('No orders'));
        return ListView(children: docs.map((e) {
          final d = e.data();
          return ListTile(
            title: Text('${d['productName']} • Qty ${d['quantityOrdered']}'),
            subtitle: Text('Buyer: ${d['customerDisplayName']} • Status: ${d['status']}'),
            trailing: PopupMenuButton<String>(
              onSelected: (v) => e.reference.update({'status': v}),
              itemBuilder: (c) => const [
                PopupMenuItem(value: 'accepted', child: Text('Accept')),
                PopupMenuItem(value: 'rejected', child: Text('Reject')),
                PopupMenuItem(value: 'delivered', child: Text('Mark delivered')),
              ],
            ),
          );
        }).toList());
      },
    );
  }
}

class _SamplesList extends StatelessWidget {
  final Stream<QuerySnapshot<Map<String, dynamic>>> stream;
  const _SamplesList({required this.stream});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: stream,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final docs = snap.data!.docs;
        if (docs.isEmpty) return const Center(child: Text('No sample requests'));
        return ListView(children: docs.map((e) {
          final d = e.data();
          return ListTile(
            title: Text('${d['productName']} • ${d['customerDisplayName']}'),
            subtitle: Text('Status: ${d['status'] ?? 'pending'} • ReqID: ${d['requestId']}'),
            trailing: PopupMenuButton<String>(
              onSelected: (v) => e.reference.update({'status': v}),
              itemBuilder: (c) => const [
                PopupMenuItem(value: 'approved', child: Text('Approve')),
                PopupMenuItem(value: 'delivered', child: Text('Delivered')),
              ],
            ),
          );
        }).toList());
      },
    );
  }
}

// CustomerHomeScreen
class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});
  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance.collection('producer').where('status', isEqualTo: 'active').snapshots();
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Marketplace', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerOrdersScreen())),
            icon: const Icon(Icons.receipt, color: Colors.white),
            tooltip: 'My Orders',
          ),
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MessagesScreen())),
            icon: const Icon(Icons.chat, color: Colors.white),
            tooltip: 'Messages',
          ),
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/role', (_) => false);
              }
            },
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade100,
            ],
          ),
        ),
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.green.shade700),
                    hintText: 'Search products...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  onChanged: (v) => setState(() => _query = v.toLowerCase()),
                ),
              ),
            ),
            // Products List
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: stream,
                builder: (context, snap) {
                  if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                  final items = snap.data!.docs.where((e) => (e.data()['productName'] ?? '').toString().toLowerCase().contains(_query)).toList();
                  if (items.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey.shade400),
                          const SizedBox(height: 16),
                          const Text('No products available', style: TextStyle(fontSize: 18, color: Colors.grey)),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final d = items[i].data();
                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: InkWell(
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(productDoc: items[i]))),
                          borderRadius: BorderRadius.circular(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (d['imageUrl'] != null)
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                  child: Image.network(
                                    d['imageUrl'],
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      height: 160,
                                      color: Colors.grey.shade200,
                                      child: Icon(Icons.image_not_supported, size: 60, color: Colors.grey.shade400),
                                    ),
                                  ),
                                )
                              else
                                Container(
                                  height: 160,
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade100,
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                  ),
                                  child: Icon(Icons.eco, size: 60, color: Colors.green.shade300),
                                ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      d['productName'] ?? 'Product',
                                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.green.shade50,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            d['category'] ?? 'Uncategorized',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.green.shade700,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '₹${d['unitPrice']}',
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green.shade700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ProductDetailScreen
class ProductDetailScreen extends StatelessWidget {
  final QueryDocumentSnapshot<Map<String, dynamic>> productDoc;
  const ProductDetailScreen({super.key, required this.productDoc});

  @override
  Widget build(BuildContext context) {
    final d = productDoc.data();
    final producerId = d['ownerId'];
    
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(d['productName'] ?? 'Product', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade100,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              // Product Image Card
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: d['imageUrl'] != null
                      ? Image.network(
                          d['imageUrl'],
                          height: 240,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 240,
                            color: Colors.grey.shade200,
                            child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey.shade400),
                          ),
                        )
                      : Container(
                          height: 240,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.green.shade100, Colors.teal.shade100],
                            ),
                          ),
                          child: Icon(Icons.eco, size: 100, color: Colors.green.shade300),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Product Details Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d['productName'] ?? 'Product',
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              d['category'] ?? 'Uncategorized',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '₹${d['unitPrice']} / unit',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow(Icons.inventory_2, 'Available: ${d['availableQuantity']} units'),
                      _buildInfoRow(Icons.shopping_cart, 'Min Order: ${d['minOrderQuantity']} units'),
                      _buildInfoRow(Icons.local_shipping, 'Delivery: ${(d['deliveryMethods'] as List?)?.join(', ') ?? 'Not specified'}'),
                      const Divider(height: 32),
                      const Text(
                        'Description',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        d['description'] ?? 'No description available',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Producer Contact Information Card
              FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                future: FirebaseFirestore.instance.collection('users').doc(producerId).get(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Card(
                      elevation: 4,
                      child: const Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    );
                  }
                  final producerData = snapshot.data!.data() ?? {};
                  final producerName = producerData['name'] ?? 'Producer';
                  final producerEmail = producerData['email'] ?? '';
                  final producerPhone = producerData['phone'] ?? '';
                  final producerCompany = producerData['company'] ?? '';
                  
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.person, size: 32, color: Colors.green.shade700),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Producer Information',
                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      producerName,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          if (producerCompany.isNotEmpty)
                            _buildContactRow(Icons.business, producerCompany),
                          if (producerPhone.isNotEmpty)
                            _buildContactRow(Icons.phone, producerPhone),
                          if (producerEmail.isNotEmpty)
                            _buildContactRow(Icons.email, producerEmail),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                final uid = FirebaseAuth.instance.currentUser!.uid;
                                final conversationId = '${uid}_${producerId}_${productDoc.id}';
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ChatDetailScreen(
                                      conversationId: conversationId,
                                      receiverId: producerId,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.chat),
                              label: const Text('Contact Producer'),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                side: BorderSide(color: Colors.green.shade700, width: 2),
                                foregroundColor: Colors.green.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PlaceOrderScreen(
                              productId: productDoc.id,
                              productName: d['productName'],
                              unitPrice: (d['unitPrice'] as num).toDouble(),
                              producerId: producerId,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('Order Now'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final user = FirebaseAuth.instance.currentUser!;
                      final reqId = 'ECO${DateTime.now().millisecondsSinceEpoch}';
                      await FirebaseFirestore.instance.collection('requestId').doc(reqId).set({
                        'requestId': reqId,
                        'productId': productDoc.id,
                        'productName': d['productName'],
                        'producerId': producerId,
                        'producerDisplayName': '', // Will be populated when fetched
                        'customerId': user.uid,
                        'customerDisplayName': user.email,
                        'status': 'pending',
                        'requestDate': FieldValue.serverTimestamp(),
                      });
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sample requested successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.inventory_2),
                    label: const Text('Request Sample'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      backgroundColor: Colors.teal.shade700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.green.shade700),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// PlaceOrderScreen
class PlaceOrderScreen extends StatefulWidget {
  final String productId; final String productName; final double unitPrice; final String producerId;
  const PlaceOrderScreen({super.key, required this.productId, required this.productName, required this.unitPrice, required this.producerId});
  @override
  State<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends State<PlaceOrderScreen> {
  final _qty = TextEditingController(text: '1');
  final _address = TextEditingController();
  bool _saving = false;
  @override
  Widget build(BuildContext context) {
    final qty = int.tryParse(_qty.text) ?? 1;
    final total = qty * widget.unitPrice;
    return Scaffold(
      appBar: AppBar(title: const Text('Place order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text('Product: ${widget.productName}'),
          TextField(controller: _qty, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity')),
          Text('Total price: ₹$total'),
          TextField(controller: _address, decoration: const InputDecoration(labelText: 'Delivery address or instructions')),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _saving ? null : () async {
              setState(() { _saving = true; });
              final user = FirebaseAuth.instance.currentUser!;
              final orderId = 'ECO_${DateTime.now().millisecondsSinceEpoch}';
              await FirebaseFirestore.instance.collection('orders').doc(orderId).set({
                'orderId': orderId,
                'productId': widget.productId,
                'productName': widget.productName,
                'producerId': widget.producerId,
                'producerDisplayName': '',
                'customerId': user.uid,
                'customerDisplayName': user.email,
                'quantityOrdered': int.tryParse(_qty.text) ?? 1,
                'totalPrice': total,
                'unitPriceAtOrder': widget.unitPrice,
                'status': 'pending',
                'paymentStatus': 'pending_confirmation',
                'createdAT': FieldValue.serverTimestamp(),
                'address': _address.text.trim(),
              });
              if (!mounted) return;
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CustomerOrdersScreen()));
            },
            child: _saving ? const CircularProgressIndicator() : const Text('Confirm order'),
          ),
        ]),
      ),
    );
  }
}

// CustomerOrdersScreen
class CustomerOrdersScreen extends StatelessWidget {
  const CustomerOrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final stream = FirebaseFirestore.instance.collection('orders').where('customerId', isEqualTo: uid).snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('My orders')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text('No orders yet'));
          return ListView(children: docs.map((e) {
            final d = e.data();
            return ListTile(
              title: Text('${d['productName']} • Qty ${d['quantityOrdered']}'),
              subtitle: Text('Status: ${d['status']} • Payment: ${d['paymentStatus']}'),
            );
          }).toList());
        },
      ),
    );
  }
}

// MessagesScreen
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final stream = FirebaseFirestore.instance.collection('chatMessages').orderBy('timestamp', descending: true).snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final messages = snap.data!.docs.where((d) {
            final m = d.data();
            return m['senderId'] == uid || m['receiverId'] == uid;
          }).toList();
          final convs = <String, Map<String, dynamic>>{};
          for (final m in messages) { convs[m.data()['conversationId']] = m.data(); }
          if (convs.isEmpty) return const Center(child: Text('No conversations'));
          final entries = convs.entries.toList();
          return ListView.builder(
            itemCount: entries.length,
            itemBuilder: (context, i) {
              final c = entries[i];
              final receiverId = c.value['senderId'] == uid ? c.value['receiverId'] : c.value['senderId'];
              return ListTile(
                title: Text('Conversation: ${c.key.substring(0, 10)}...'),
                subtitle: Text(c.value['text'] ?? ''),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailScreen(conversationId: c.key, receiverId: receiverId))),
              );
            },
          );
        },
      ),
    );
  }
}

// ChatDetailScreen
class ChatDetailScreen extends StatefulWidget {
  final String conversationId; final String receiverId;
  const ChatDetailScreen({super.key, required this.conversationId, required this.receiverId});
  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _text = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _text.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final stream = FirebaseFirestore.instance
        .collection('chatMessages')
        .where('conversationId', isEqualTo: widget.conversationId)
        .orderBy('timestamp', descending: false)
        .snapshots();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Chat', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade700,
              Colors.green.shade400,
              Colors.teal.shade100,
            ],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 80), // Space for app bar
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: stream,
                builder: (context, snap) {
                  if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                  final docs = snap.data!.docs;
                  
                  // Scroll to bottom when new messages arrive
                  if (docs.isNotEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _scrollToBottom();
                    });
                  }

                  if (docs.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline, size: 80, color: Colors.white54),
                          SizedBox(height: 16),
                          Text('No messages yet', style: TextStyle(fontSize: 18, color: Colors.white70)),
                          SizedBox(height: 8),
                          Text('Start the conversation!', style: TextStyle(fontSize: 14, color: Colors.white54)),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12.0),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final d = docs[index].data();
                      final isMe = d['senderId'] == uid;
                      final timestamp = (d['timestamp'] as Timestamp?)?.toDate();
                      
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (!isMe) ...[
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.person, size: 20, color: Colors.green.shade700),
                              ),
                              const SizedBox(width: 8),
                            ],
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isMe ? Colors.green.shade700 : Colors.white,
                                  borderRadius: BorderRadius.only(
                                    topLeft: const Radius.circular(16),
                                    topRight: const Radius.circular(16),
                                    bottomLeft: Radius.circular(isMe ? 16 : 4),
                                    bottomRight: Radius.circular(isMe ? 4 : 16),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      d['text'] ?? '',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: isMe ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    if (timestamp != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: isMe ? Colors.white70 : Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                            if (isMe) ...[
                              const SizedBox(width: 8),
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.person, size: 20, color: Colors.green.shade700),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Message Input Area
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _text,
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          prefixIcon: IconButton(
                            icon: Icon(Icons.sentiment_satisfied_alt_outlined, color: Colors.grey.shade600),
                            onPressed: () {
                              // Emoji picker can be added here
                            },
                          ),
                        ),
                        maxLines: null,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.green.shade700,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _sendMessage,
                          borderRadius: BorderRadius.circular(28),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Icon(
                              Icons.send,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    if (_text.text.trim().isEmpty) return;
    
    final uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseFirestore.instance.collection('chatMessages').add({
      'conversationId': widget.conversationId,
      'senderId': uid,
      'receiverId': widget.receiverId,
      'text': _text.text.trim(),
      'timestamp': FieldValue.serverTimestamp(),
    }).then((_) {
      _text.clear();
      _scrollToBottom();
    });
  }
}

// ProfileScreen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final ref = FirebaseFirestore.instance.collection('users').doc(uid);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), actions: [
        IconButton(onPressed: () async { await FirebaseAuth.instance.signOut(); if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, '/role', (_) => false); }, icon: const Icon(Icons.logout))
      ]),
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: ref.get(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final d = snap.data!.data() ?? {};
          final name = TextEditingController(text: d['name']);
          final phone = TextEditingController(text: d['phone']);
          final company = TextEditingController(text: d['company']);
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: phone, decoration: const InputDecoration(labelText: 'Phone')),
              TextField(controller: company, decoration: const InputDecoration(labelText: 'Company')),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: () => ref.update({'name': name.text, 'phone': phone.text, 'company': company.text}), child: const Text('Save')),
            ]),
          );
        },
      ),
    );
  }
}

// SettingsScreen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  String _language = 'en';
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() { _notifications = p.getBool('notify') ?? true; _language = p.getString('lang') ?? 'en'; });
  }
  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('notify', _notifications);
    await p.setString('lang', _language);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved')));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          SwitchListTile(value: _notifications, onChanged: (v) => setState(() => _notifications = v), title: const Text('Enable notifications')),
          DropdownButton<String>(value: _language, items: const [DropdownMenuItem(value: 'en', child: Text('English')), DropdownMenuItem(value: 'hi', child: Text('Hindi'))], onChanged: (v) => setState(() => _language = v ?? 'en')),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _save, child: const Text('Save')),
        ]),
      ),
    );
  }
}

// AdminDashboardScreen
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});
  Future<Map<String, int>> _counts() async {
    final users = await FirebaseFirestore.instance.collection('users').get();
    final products = await FirebaseFirestore.instance.collection('producer').get();
    final pending = products.docs.where((d) => (d.data()['status'] ?? 'active') != 'approved').length;
    return {'users': users.size, 'listings': products.size, 'pending': pending};
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: FutureBuilder<Map<String, int>>(
        future: _counts(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final c = snap.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Wrap(spacing: 12, runSpacing: 12, children: [
                _StatCard(title: 'Users', value: c['users']!),
                _StatCard(title: 'Listings', value: c['listings']!),
                _StatCard(title: 'Pending approvals', value: c['pending']!),
              ]),
              const SizedBox(height: 20),
              Wrap(spacing: 12, children: [
                ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminListingsScreen())), child: const Text('Manage listings')),
                ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminUsersScreen())), child: const Text('Manage users')),
              ]),
            ]),
          );
        },
      ),
    );
  }
}

class AdminListingsScreen extends StatelessWidget {
  const AdminListingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance.collection('producer').snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('All listings')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          return ListView(children: docs.map((e) {
            final d = e.data();
            final status = d['status'] ?? 'active';
            return ListTile(
              title: Text(d['productName'] ?? ''),
              subtitle: Text('Producer: ${d['ownerId']} • Status: $status'),
              trailing: PopupMenuButton<String>(
                onSelected: (v) => e.reference.update({'status': v}),
                itemBuilder: (c) => const [
                  PopupMenuItem(value: 'approved', child: Text('Approve')),
                  PopupMenuItem(value: 'rejected', child: Text('Reject')),
                  PopupMenuItem(value: 'hidden', child: Text('Hide')),
                ],
              ),
            );
          }).toList());
        },
      ),
    );
  }
}

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance.collection('users').snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('Manage users')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          return ListView(children: docs.map((e) {
            final d = e.data();
            final status = d['status'] ?? 'active';
            return ListTile(
              title: Text(d['name'] ?? d['email'] ?? ''),
              subtitle: Text('Role: ${d['role']} • Status: $status'),
              trailing: PopupMenuButton<String>(
                onSelected: (v) => e.reference.update({'status': v}),
                itemBuilder: (c) => const [
                  PopupMenuItem(value: 'active', child: Text('Unblock')),
                  PopupMenuItem(value: 'blocked', child: Text('Block')),
                ],
              ),
            );
          }).toList());
        },
      ),
    );
  }
}
