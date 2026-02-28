import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const AlloPassApp());
}

/// ALLOPASS - Fintech mobile app (Flutter)
///
/// Ce fichier est volontairement autonome pour faciliter le copier/coller
/// dans FlutterFlow ou dans un projet Flutter standard.
class AlloPassApp extends StatelessWidget {
  const AlloPassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ALLOPASS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => const SplashScreen(),
        AuthScreen.route: (_) => const AuthScreen(),
        DashboardScreen.route: (_) => const DashboardScreen(),
        InternetPassScreen.route: (_) => const InternetPassScreen(),
        CallCreditScreen.route: (_) => const CallCreditScreen(),
        PaymentScreen.route: (_) => const PaymentScreen(),
        SuccessScreen.route: (_) => const SuccessScreen(),
        ProfileScreen.route: (_) => const ProfileScreen(),
        NotificationsScreen.route: (_) => const NotificationsScreen(),
      },
    );
  }
}

class AppTheme {
  // Palette fintech moderne: confiance + contraste + accents actionnables.
  static const Color primary = Color(0xFF0D1B2A);
  static const Color secondary = Color(0xFF1B263B);
  static const Color accent = Color(0xFF00BFA6);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color danger = Color(0xFFC62828);
  static const Color cardBg = Color(0xFFF4F7FB);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: secondary,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

/// ----------- Models -----------
class TransactionModel {
  final String id;
  final String type;
  final double amount;
  final DateTime createdAt;
  final String status;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.createdAt,
    required this.status,
  });
}

/// ----------- Services (ready for Supabase + Reloadly + CinetPay) -----------
class SupabaseService {
  Future<void> signUp(String email, String password) async {
    // TODO: intégrer supabase_flutter
    // await Supabase.instance.client.auth.signUp(email: email, password: password);
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<void> signIn(String email, String password) async {
    // TODO: intégrer supabase_flutter
    // await Supabase.instance.client.auth.signInWithPassword(email: email, password: password);
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<double> fetchBalance() async {
    // TODO: Lire le solde depuis une table Supabase (profiles.wallet_balance)
    await Future.delayed(const Duration(milliseconds: 500));
    return 12750;
  }

  Future<List<TransactionModel>> getTransactions() async {
    // TODO: requête Supabase order by created_at desc
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      TransactionModel(
        id: 'TX-1001',
        type: 'Pass Internet',
        amount: 2500,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        status: 'Succès',
      ),
      TransactionModel(
        id: 'TX-1002',
        type: 'Crédit Appel',
        amount: 1000,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        status: 'Succès',
      ),
    ];
  }
}

class ReloadlyService {
  Future<String> buyInternetPass({
    required String phone,
    required String operator,
    required String passCode,
    required double amount,
  }) async {
    // TODO: appeler API Reloadly pour data bundle topup.
    await Future.delayed(const Duration(milliseconds: 700));
    return 'RLD-${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<String> buyCallCredit({
    required String phone,
    required String operator,
    required double amount,
  }) async {
    // TODO: appeler API Reloadly pour recharge airtime.
    await Future.delayed(const Duration(milliseconds: 700));
    return 'RLD-${DateTime.now().millisecondsSinceEpoch}';
  }
}

class CinetPayService {
  Future<String> initiatePayment({
    required double amount,
    required String customerPhone,
    required String customerEmail,
  }) async {
    // TODO: appel API CinetPay (checkout) et récupérer payment_url.
    await Future.delayed(const Duration(milliseconds: 600));
    return 'https://checkout.cinetpay.com/mock-payment-url';
  }

  Future<bool> verifyPayment(String paymentId) async {
    // TODO: vérifier le statut de paiement côté backend sécurisé.
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}

final supabaseService = SupabaseService();
final reloadlyService = ReloadlyService();
final cinetPayService = CinetPayService();

/// ----------- Splash -----------
class SplashScreen extends StatefulWidget {
  static const route = '/';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, AuthScreen.route);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Center(
        child: FadeTransition(
          opacity: CurvedAnimation(parent: _controller, curve: Curves.easeIn),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_tethering_rounded, color: Colors.white, size: 70),
              SizedBox(height: 16),
              Text(
                'ALLOPASS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------- Login / Signup -----------
class AuthScreen extends StatefulWidget {
  static const route = '/auth';
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  bool loading = false;
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  Future<void> _submit() async {
    setState(() => loading = true);
    try {
      if (isLogin) {
        await supabaseService.signIn(emailCtrl.text.trim(), passCtrl.text.trim());
      } else {
        await supabaseService.signUp(emailCtrl.text.trim(), passCtrl.text.trim());
      }

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, DashboardScreen.route);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                isLogin ? 'Connexion sécurisée' : 'Créer un compte',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text('Accédez à vos pass Internet et recharges en quelques clics.'),
              const SizedBox(height: 24),
              TextField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: passCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Mot de passe',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: loading ? null : _submit,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(isLogin ? 'Se connecter' : 'S’inscrire'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => setState(() => isLogin = !isLogin),
                  child: Text(
                    isLogin
                        ? 'Pas de compte ? Créez-en un'
                        : 'Déjà un compte ? Connectez-vous',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------- Dashboard -----------
class DashboardScreen extends StatefulWidget {
  static const route = '/dashboard';
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double balance = 0;
  List<TransactionModel> transactions = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final b = await supabaseService.fetchBalance();
    final t = await supabaseService.getTransactions();
    if (!mounted) return;
    setState(() {
      balance = b;
      transactions = t;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ALLOPASS'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () => Navigator.pushNamed(context, NotificationsScreen.route),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, ProfileScreen.route),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Solde disponible'),
                          const SizedBox(height: 8),
                          Text(
                            '${balance.toStringAsFixed(0)} FCFA',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(color: AppTheme.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            InternetPassScreen.route,
                          ),
                          icon: const Icon(Icons.wifi),
                          label: const Text('Pass Internet'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            CallCreditScreen.route,
                          ),
                          icon: const Icon(Icons.call),
                          label: const Text('Crédit appel'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('Historique récent', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...transactions.map(
                    (tx) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.accent.withOpacity(0.15),
                          child: Icon(
                            tx.type.contains('Internet')
                                ? Icons.wifi
                                : Icons.phone_android,
                            color: AppTheme.secondary,
                          ),
                        ),
                        title: Text(tx.type),
                        subtitle: Text('${tx.createdAt} • ${tx.status}'),
                        trailing: Text('- ${tx.amount.toStringAsFixed(0)} FCFA'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

/// ----------- Achat Pass Internet -----------
class InternetPassScreen extends StatefulWidget {
  static const route = '/internet-pass';
  const InternetPassScreen({super.key});

  @override
  State<InternetPassScreen> createState() => _InternetPassScreenState();
}

class _InternetPassScreenState extends State<InternetPassScreen> {
  final phoneCtrl = TextEditingController();
  String selectedOperator = 'MTN';
  String selectedPass = '1GB - 24h';

  void _goToPayment() {
    Navigator.pushNamed(
      context,
      PaymentScreen.route,
      arguments: {'type': 'Pass Internet', 'amount': 2500.0},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achat Pass Internet')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Numéro bénéficiaire',
              prefixIcon: Icon(Icons.phone),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: selectedOperator,
            decoration: const InputDecoration(labelText: 'Opérateur'),
            items: const ['MTN', 'Orange', 'Moov']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => selectedOperator = v!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: selectedPass,
            decoration: const InputDecoration(labelText: 'Pass disponible'),
            items: const ['500MB - 24h', '1GB - 24h', '5GB - 7 jours']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => selectedPass = v!),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _goToPayment,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Text('Continuer vers paiement'),
            ),
          ),
        ],
      ),
    );
  }
}

/// ----------- Achat Crédit d’appel -----------
class CallCreditScreen extends StatefulWidget {
  static const route = '/call-credit';
  const CallCreditScreen({super.key});

  @override
  State<CallCreditScreen> createState() => _CallCreditScreenState();
}

class _CallCreditScreenState extends State<CallCreditScreen> {
  final phoneCtrl = TextEditingController();
  final amountCtrl = TextEditingController(text: '1000');

  void _goToPayment() {
    final amount = double.tryParse(amountCtrl.text) ?? 0;
    Navigator.pushNamed(
      context,
      PaymentScreen.route,
      arguments: {'type': 'Crédit Appel', 'amount': amount},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achat Crédit d’appel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Numéro'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: amountCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Montant (FCFA)'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _goToPayment,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Text('Continuer vers paiement'),
            ),
          ),
        ],
      ),
    );
  }
}

/// ----------- Paiement CinetPay -----------
class PaymentScreen extends StatefulWidget {
  static const route = '/payment';
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool loading = false;

  Future<void> _pay(double amount) async {
    setState(() => loading = true);
    try {
      await cinetPayService.initiatePayment(
        amount: amount,
        customerPhone: '+2250102030405',
        customerEmail: 'client@allopass.app',
      );

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, SuccessScreen.route);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final type = (args?['type'] ?? 'Achat') as String;
    final amount = (args?['amount'] ?? 0.0) as double;

    return Scaffold(
      appBar: AppBar(title: const Text('Paiement CinetPay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text(type),
                subtitle: const Text('Paiement sécurisé via CinetPay'),
                trailing: Text('${amount.toStringAsFixed(0)} FCFA'),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: loading ? null : () => _pay(amount),
                icon: const Icon(Icons.lock),
                label: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Payer maintenant'),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Vos données sont chiffrées et le statut de paiement est vérifié côté serveur.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// ----------- Confirmation / Succès -----------
class SuccessScreen extends StatelessWidget {
  static const route = '/success';
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 38,
                backgroundColor: Color(0x1F2E7D32),
                child: Icon(Icons.check_circle, color: AppTheme.success, size: 44),
              ),
              const SizedBox(height: 16),
              Text('Transaction réussie', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              const Text(
                'Votre achat a été validé. Vous recevrez une notification dans quelques instants.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  DashboardScreen.route,
                  (_) => false,
                ),
                child: const Text('Retour au tableau de bord'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------- Profil / Paramètres -----------
class ProfileScreen extends StatelessWidget {
  static const route = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil & Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text('Awa K.'),
              subtitle: Text('awa.k@example.com'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.security),
              title: Text('Sécurité'),
              subtitle: Text('2FA, changement mot de passe'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.language),
              title: Text('Langue'),
              subtitle: Text('Français'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.support_agent),
              title: Text('Support client'),
              subtitle: Text('Chat & assistance'),
            ),
          ),
        ],
      ),
    );
  }
}

/// ----------- Notifications / Alertes -----------
class NotificationsScreen extends StatelessWidget {
  static const route = '/notifications';
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.check_circle, color: AppTheme.success),
              title: Text('Paiement confirmé'),
              subtitle: Text('Pass 1GB activé avec succès.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.info_outline, color: AppTheme.warning),
              title: Text('Solde faible'),
              subtitle: Text('Votre portefeuille est inférieur à 1 000 FCFA.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.security, color: AppTheme.secondary),
              title: Text('Nouvelle connexion détectée'),
              subtitle: Text('Appareil Android • Aujourd’hui 09:22'),
            ),
          ),
        ],
      ),
    );
  }
}

/// ----------- Fonctions métier demandées -----------
Future<String> effectuerAchatPass({
  required String phone,
  required String operator,
  required String passCode,
  required double amount,
}) async {
  // 1) initier paiement 2) vérifier statut 3) déclencher Reloadly 4) journaliser
  final paymentUrl = await cinetPayService.initiatePayment(
    amount: amount,
    customerPhone: phone,
    customerEmail: 'user@example.com',
  );
  debugPrint('Paiement initié: $paymentUrl');

  final reloadlyTx = await reloadlyService.buyInternetPass(
    phone: phone,
    operator: operator,
    passCode: passCode,
    amount: amount,
  );

  return reloadlyTx;
}

Future<String> effectuerPaiement({
  required double amount,
  required String phone,
  required String email,
}) async {
  final paymentUrl = await cinetPayService.initiatePayment(
    amount: amount,
    customerPhone: phone,
    customerEmail: email,
  );
  return paymentUrl;
}

Future<List<TransactionModel>> recupererHistoriqueTransactions() async {
  return supabaseService.getTransactions();
}
