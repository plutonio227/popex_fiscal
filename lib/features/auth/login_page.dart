import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Pega o tamanho da tela para sabermos se é Desktop ou Mobile
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    return Scaffold(
      backgroundColor: Colors.white,
      body: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
    );
  }

  // ==========================================
  // LAYOUT DESKTOP (50% Laranja / 50% Branco)
  // ==========================================
  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // Lado Esquerdo (Laranja Popex)
        Expanded(
          child: Container(
            color: const Color(0xFFFF4500),
            child: const Center(
              child: Text(
                'Popex™',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),
        // Lado Direito (Formulário Branco)
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: const _LoginForm(),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // LAYOUT MOBILE (Apenas Formulário Branco)
  // ==========================================
  Widget _buildMobileLayout() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Popex™',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF4500),
                ),
              ),
              SizedBox(height: 40),
              _LoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// O FORMULÁRIO DE LOGIN EM SI
// ==========================================
class _LoginForm extends StatelessWidget {
  const _LoginForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Login',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 32),
        // Campo Usuário
        const Text('Usuário', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: 'usuario@e-mail.com.br',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
        const SizedBox(height: 24),
        // Campo Senha
        const Text('Senha', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(
          obscureText: true, // Esconde a senha com "pontinhos"
          decoration: InputDecoration(
            hintText: '••••••••',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
        const SizedBox(height: 16),
        // Esqueci a senha e Lembrar-me
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Checkbox(value: false, onChanged: (value) {}, activeColor: const Color(0xFFFF4500)),
                const Text('Lembrar credenciais', style: TextStyle(color: Color(0xFFFF4500), fontSize: 12)),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: const Text('Esqueceu sua senha?', style: TextStyle(color: Color(0xFFFF4500), fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 32),
        // Botão Entrar
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4500),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              // Futuramente vai validar na API
              print('Tentando fazer login...');
            },
            child: const Text('Entrar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}