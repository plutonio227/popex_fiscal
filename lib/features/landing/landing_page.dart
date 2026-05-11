import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const _NavBar(),
            const _HeroSection(),
            const _FeaturesSection(),
            const _PricingSection(),
            const _Footer(),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 1. BARRA DE NAVEGAÇÃO (CABEÇALHO)
// ==========================================
class _NavBar extends StatelessWidget {
  const _NavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo Popex (Texto por enquanto)
          const Text(
            'Popex™',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF4500), // Laranja Popex
            ),
          ),
          // Botões de Ação
          Row(
            children: [
              TextButton(
  onPressed: () => context.go('/login'), // <-- Substitua por isso aqui!
  child: const Text(
    'Entrar',
    style: TextStyle(color: Colors.black87, fontSize: 16),
  ),
),
              const SizedBox(width: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF4500),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: const Text('Assinar Agora', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// ==========================================
// 2. SEÇÃO PRINCIPAL (HERO)
// ==========================================
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: const Color(0xFFFFF5F2), // Fundo laranja bem clarinho
      child: Column(
        children: [
          const Text(
            'Automação Fiscal Inteligente\npara Varejo e Contabilidades',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1A1A1A),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Chega de caçar XML no final do mês. Conecte seu PDV, \nautomatize o envio para o contador e tenha dashboards em tempo real.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4500),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {},
            child: const Text('Começar Teste Grátis', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 3. SEÇÃO DE BENEFÍCIOS (FEATURES)
// ==========================================
class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      child: Wrap(
        spacing: 40,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: const [
          _FeatureCard(
            icon: Icons.cloud_sync,
            title: 'Sincronização Automática',
            desc: 'Nosso agente local captura seus XMLs direto do computador e envia para a nuvem em segurança.',
          ),
          _FeatureCard(
            icon: Icons.dashboard,
            title: 'Dashboards em Tempo Real',
            desc: 'Acompanhe seu faturamento, impostos e notas em contingência de forma visual e intuitiva.',
          ),
          _FeatureCard(
            icon: Icons.people,
            title: 'Acesso para Contadores',
            desc: 'Área exclusiva para o seu escritório contábil baixar lotes mensais com um único clique.',
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _FeatureCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 40, color: const Color(0xFFFF4500)),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(desc, style: const TextStyle(color: Colors.black54, height: 1.5)),
        ],
      ),
    );
  }
}

// ==========================================
// 4. SEÇÃO DE PLANOS (PRICING)
// ==========================================
class _PricingSection extends StatelessWidget {
  const _PricingSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFFAFAFA),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          const Text(
            'Planos que crescem com você',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: const [
              _PricingCard(
                title: 'Lojista Básico',
                price: 'R\$ 49,90',
                features: ['Até 1 CNPJ', 'Dashboards Básicos', 'Guarda de XML por 5 anos', 'Suporte por Email'],
              ),
              _PricingCard(
                title: 'Contabilidade Pro',
                price: 'R\$ 199,90',
                features: ['Até 50 CNPJs', 'Portal do Contador', 'Download em Lote (.zip)', 'Suporte Prioritário'],
                isHighlighted: true, // Destaca o plano do meio
              ),
              _PricingCard(
                title: 'Rede/Franquia',
                price: 'Consulte',
                features: ['CNPJs Ilimitados', 'API de Integração', 'Dashboard de Grupo', 'Gerente de Conta'],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;
  final bool isHighlighted;

  const _PricingCard({
    required this.title,
    required this.price,
    required this.features,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlighted ? const Color(0xFFFF4500) : Colors.grey.shade200,
          width: isHighlighted ? 2 : 1,
        ),
        boxShadow: isHighlighted
            ? [BoxShadow(color: const Color(0xFFFF4500).withOpacity(0.2), blurRadius: 20)]
            : [],
      ),
      child: Column(
        children: [
          if (isHighlighted)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFF4500),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('MAIS ESCOLHIDO', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          Text(price, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
          const Text('/mês', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 30),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 20),
                    const SizedBox(width: 10),
                    Text(f, style: const TextStyle(color: Colors.black87)),
                  ],
                ),
              )),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isHighlighted ? const Color(0xFFFF4500) : Colors.white,
                foregroundColor: isHighlighted ? Colors.white : const Color(0xFFFF4500),
                side: BorderSide(color: const Color(0xFFFF4500)),
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {},
              child: const Text('Assinar Plano', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. RODAPÉ (FOOTER)
// ==========================================
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF1A1A1A),
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: const Center(
        child: Text(
          '© 2026 Popex Software. Todos os direitos reservados.',
          style: TextStyle(color: Colors.white54),
        ),
      ),
    );
  }
}