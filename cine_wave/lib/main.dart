import 'package:flutter/material.dart';

void main() => runApp(const CineStoreApp());

const bg = Color(0xFF0B0E18);
const panel = Color(0xFF171C29);
const panel2 = Color(0xFF202636);
const pink = Color(0xFFFF4D70);
const green = Color(0xFF35E6A1);
const muted = Color(0xFFAAB2C4);

class CineStoreApp extends StatelessWidget {
  const CineStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineWave — Streaming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink, brightness: Brightness.dark,
          surface: panel, primary: pink,
        ),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const StoreHome(),
    );
  }
}

class Movie {
  final String title, category, year, rating, description;
  final IconData icon;
  final List<Color> colors;
  const Movie(this.title, this.category, this.year, this.rating,
      this.description, this.icon, this.colors);
}

const movies = [
  Movie('Horizonte Singular', 'Ficção científica', '2025', '9.2',
      'Uma jornada além dos limites conhecidos.', Icons.rocket_launch,
      [Color(0xFF34206D), Color(0xFFEC477E)]),
  Movie('Código da Cidade', 'Suspense', '2025', '8.8',
      'Um mistério que transforma uma cidade inteira.', Icons.location_city,
      [Color(0xFF123B53), Color(0xFFEF5364)]),
  Movie('Reino das Sombras', 'Aventura', '2025', '9.4',
      'Uma aventura épica em um mundo extraordinário.', Icons.shield_moon,
      [Color(0xFF172D69), Color(0xFF3C9FC5)]),
  Movie('Abismo Luminoso', 'Documentário', '2025', '9.0',
      'Descubra paisagens e histórias impressionantes.', Icons.waves,
      [Color(0xFF063D4C), Color(0xFF27C6A2)]),
];

class StoreHome extends StatefulWidget {
  const StoreHome({super.key});
  @override
  State<StoreHome> createState() => _StoreHomeState();
}

class _StoreHomeState extends State<StoreHome> {
  String category = 'Todos';
  String search = '';
  int faqOpen = 0;

  void notice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        final horizontal = constraints.maxWidth > 1200 ? 64.0 :
            constraints.maxWidth > 700 ? 32.0 : 18.0;
        return SelectionArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _header(wide, horizontal)),
              SliverToBoxAdapter(child: _hero(wide, horizontal)),
              SliverToBoxAdapter(child: _downloads(wide, horizontal)),
              SliverToBoxAdapter(child: _catalog(wide, horizontal)),
              SliverToBoxAdapter(child: _plans(wide, horizontal)),
              SliverToBoxAdapter(child: _faq(horizontal)),
              SliverToBoxAdapter(child: _footer(wide, horizontal)),
            ],
          ),
        );
      }),
    );
  }

  Widget _header(bool wide, double pad) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF101521),
        border: Border(bottom: BorderSide(color: Colors.white10)),
      ),
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: 13),
      child: Row(children: [
        _logo(),
        const SizedBox(width: 28),
        if (wide) ...[
          _nav('Início', () => _goTop()),
          _nav('Filmes', () => setState(() => category = 'Filmes')),
          _nav('Séries', () => setState(() => category = 'Séries')),
          _nav('Planos', () => notice('Confira os planos logo abaixo.')),
          const Spacer(),
          SizedBox(width: 210, height: 38, child: TextField(
            onChanged: (v) => setState(() => search = v),
            decoration: InputDecoration(
              hintText: 'Buscar títulos...',
              prefixIcon: const Icon(Icons.search, size: 18),
              filled: true, fillColor: panel,
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none,
              ),
            ),
          )),
          const SizedBox(width: 10),
          _smallButton('Área do cliente', false, () => notice('Área do cliente: conecte seu sistema de login.')),
          const SizedBox(width: 8),
          _smallButton('Baixar App', true, () => notice('Adicione aqui o link oficial do seu APK.')),
        ] else ...[
          const Spacer(),
          IconButton(onPressed: () => notice('Menu: Início • Filmes • Séries • Planos'),
            icon: const Icon(Icons.menu)),
        ],
      ]),
    );
  }

  void _goTop() {
    // A navegação de seção pode ser conectada a ScrollController futuramente.
    notice('Você está na página inicial.');
  }

  Widget _logo() => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(
      width: 28, height: 28,
      decoration: BoxDecoration(color: pink, borderRadius: BorderRadius.circular(8)),
      child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 23),
    ),
    const SizedBox(width: 7),
    const Text('CineWave', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
  ]);

  Widget _nav(String text, VoidCallback onTap) => TextButton(
    onPressed: onTap,
    child: Text(text, style: const TextStyle(color: Color(0xFFD9DEEA), fontSize: 13)),
  );

  Widget _smallButton(String text, bool primary, VoidCallback onTap) =>
      FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: primary ? pink : panel2,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      );

  Widget _hero(bool wide, double pad) {
    return Container(
      padding: EdgeInsets.fromLTRB(pad, 52, pad, 48),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF101827), Color(0xFF0B101A), bg],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(child: _heroText()),
                  const SizedBox(width: 48),
                  Expanded(child: _featured()),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _heroText(), const SizedBox(height: 32), _featured(),
                ]),
        ),
      ),
    );
  }

  Widget _heroText() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _pill('✦  7 DIAS DE EXPERIÊNCIA • SEM COMPROMISSO', green),
      const SizedBox(height: 22),
      Text('ENTRETENIMENTO • APP OFICIAL',
        style: TextStyle(color: pink, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
      const SizedBox(height: 12),
      const Text('Sua diversão \n começa aqui.',
        style: TextStyle(fontSize: 42, height: 1.08, fontWeight: FontWeight.w900, letterSpacing: -1.3)),
      const SizedBox(height: 12),
      const Text('Filmes, séries e conteúdos em um só lugar. \n Uma experiência moderna, rápida e simples\\npara assistir nos seus dispositivos.',
        style: TextStyle(color: muted, fontSize: 14, height: 1.6)),
      const SizedBox(height: 22),
      Wrap(spacing: 10, runSpacing: 10, children: [
        _smallButton('⬇  Baixar aplicativo', true,
          () => notice('Configure o endereço de download do seu APK.')),
        _smallButton('▶  Conhecer plataforma', false,
          () => notice('Apresente aqui uma demonstração da plataforma.')),
      ]),
      const SizedBox(height: 22),
      const Wrap(spacing: 18, runSpacing: 10, children: [
        _FeatureMini('✓', 'Fácil instalação'),
        _FeatureMini('▣', 'Vários dispositivos'),
        _FeatureMini('◉', 'Suporte dedicado'),
      ]),
    ],
  );

  Widget _featured() => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFF05080F),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.white12),
      boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 30, offset: Offset(0, 16))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        _dot(const Color(0xFFFF536D)), const SizedBox(width: 5),
        _dot(const Color(0xFFFFC857)), const SizedBox(width: 5),
        _dot(green), const Spacer(),
        const Text('CINEWAVE • DESTAQUE', style: TextStyle(color: muted, fontSize: 9)),
      ]),
      const SizedBox(height: 10),
      Container(
        height: 220, width: double.infinity,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          gradient: LinearGradient(
            colors: [Color(0xFF102E43), Color(0xFF1B1640), Color(0xFF07131E)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: Stack(children: [
          const Center(child: Icon(Icons.movie_filter_outlined, size: 100, color: Colors.white24)),
          Positioned(left: 14, bottom: 16, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _pill('CONTEÚDO EM DESTAQUE', pink),
            const SizedBox(height: 7),
            const Text('Uma experiência \n para chamar de sua',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 21)),
          ])),
        ]),
      ),
      const SizedBox(height: 10),
      Row(children: [
        const Icon(Icons.speed, color: green, size: 16),
        const SizedBox(width: 7),
        const Expanded(child: Text('Reprodução otimizada para sua conexão',
          style: TextStyle(color: muted, fontSize: 11))),
        const Text('HD', style: TextStyle(color: green, fontWeight: FontWeight.bold)),
      ]),
    ]),
  );

  Widget _dot(Color c) => Container(width: 8, height: 8,
    decoration: BoxDecoration(color: c, shape: BoxShape.circle));

  Widget _pill(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(30)),
    child: Text(text, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w800)),
  );

  Widget _downloads(bool wide, double pad) {
    final devices = [
      (Icons.laptop_windows, 'Windows PC', 'Aplicativo para computadores Windows.', 'Instalador oficial', 'Baixar para Windows'),
      (Icons.desktop_mac, 'Apple macOS', 'Compatível com computadores Mac.', 'Versão para macOS', 'Baixar para Mac'),
      (Icons.tv, 'Smart TV & Box', 'Aproveite em sua TV e dispositivos compatíveis.', 'TV e TV Box', 'Ver dispositivos'),
      (Icons.phone_iphone, 'Celular & Tablet', 'Acesse pelo Android ou iOS compatível.', 'Android e iOS', 'Baixar aplicativo'),
    ];
    return _section(pad, 'CENTRAL DE APLICATIVOS', 'Instale no dispositivo que preferir',
      'Escolha a versão compatível com seu aparelho. Disponibilize somente instaladores próprios e verificados.',
      Column(children: [
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: devices.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: wide ? 4 : 2, crossAxisSpacing: 14, mainAxisSpacing: 14,
            mainAxisExtent: 205,
          ),
          itemBuilder: (context, i) {
            final d = devices[i];
            return _deviceCard(d.$1, d.$2, d.$3, d.$4, d.$5);
          },
        ),
        const SizedBox(height: 18),
        _requirements(),
      ]),
    );
  }

  Widget _deviceCard(IconData icon, String title, String desc, String tag, String action) =>
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Colors.white.withOpacity(.04))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: panel2, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: green, size: 20)),
            const Spacer(), _pill(tag, green),
          ]),
          const SizedBox(height: 13),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          const SizedBox(height: 6),
          Expanded(child: Text(desc, style: const TextStyle(color: muted, fontSize: 11, height: 1.45))),
          SizedBox(width: double.infinity, child: OutlinedButton(
            onPressed: () => notice('Configure o link oficial: $action.'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white, side: BorderSide(color: Colors.white12),
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(action, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          )),
        ]),
      );

  Widget _requirements() => Container(
    width: double.infinity, padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: const Color(0xFF141B28), borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('✧  Recursos e informações importantes',
        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
      const SizedBox(height: 14),
      const Wrap(spacing: 28, runSpacing: 15, children: [
        _Requirement('Instalação segura', 'Baixe arquivos apenas dos canais oficiais.'),
        _Requirement('Compatibilidade', 'Confira os requisitos antes de instalar.'),
        _Requirement('Privacidade', 'Consulte nossa política de dados.'),
        _Requirement('Suporte', 'Conte com atendimento quando precisar.'),
      ]),
    ]),
  );

  Widget _catalog(bool wide, double pad) {
    final filtered = movies.where((m) {
      final matchText = m.title.toLowerCase().contains(search.toLowerCase());
      final matchCategory = category == 'Todos' || category == 'Lançamentos' ||
          (category == 'Filmes' && m.category != 'Séries') ||
          (category == 'Séries' && m.category == 'Séries');
      return matchText && matchCategory;
    }).toList();
    return Container(
      color: const Color(0xFF090D16),
      child: _section(pad, 'CATÁLOGO DE CONTEÚDOS', 'Explore títulos em destaque',
        'Uma prévia do catálogo. Substitua os exemplos por conteúdos que você tem autorização para distribuir.',
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final c in ['Todos', 'Lançamentos', 'Filmes', 'Séries', 'Documentários'])
              ChoiceChip(
                label: Text(c),
                selected: category == c,
                onSelected: (_) => setState(() => category = c),
                selectedColor: pink,
                backgroundColor: panel,
                labelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                side: BorderSide.none,
              ),
          ]),
          const SizedBox(height: 18),
          if (filtered.isEmpty)
            const Padding(padding: EdgeInsets.all(25), child: Text('Nenhum título encontrado.'))
          else
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: wide ? 4 : 2, crossAxisSpacing: 14, mainAxisSpacing: 14,
                mainAxisExtent: 290,
              ),
              itemBuilder: (_, i) => _movieCard(filtered[i]),
            ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              const Icon(Icons.devices, color: pink, size: 27),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Assista em seus dispositivos', style: TextStyle(fontWeight: FontWeight.w800)),
                Text('Experiência adaptada para telas grandes e pequenas.',
                  style: TextStyle(color: muted, fontSize: 11)),
              ])),
              _smallButton('Conhecer planos', true, () => notice('Veja as opções de assinatura abaixo.')),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _movieCard(Movie m) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: m.colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Stack(children: [
          Positioned(right: -14, top: 12, child: Icon(m.icon, size: 120, color: Colors.white.withOpacity(.12))),
          Center(child: Icon(m.icon, size: 64, color: Colors.white.withOpacity(.8))),
          Positioned(left: 10, top: 10, child: _pill('★ ${m.rating}', green)),
          Positioned(right: 10, bottom: 10, child: _pill(m.year, Colors.white)),
        ]),
      )),
      Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 12), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(m.category, style: const TextStyle(color: pink, fontSize: 9, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(m.title, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
          const SizedBox(height: 5),
          Text(m.description, maxLines: 2, overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: muted, fontSize: 10, height: 1.35)),
        ],
      )),
    ]),
  );

  Widget _plans(bool wide, double pad) {
    final plans = [
      ('PASSE RÁPIDO', 'R\$ 14,90', '/ 20 dias', 'Ideal para experimentar a plataforma.',
        ['Acesso por 20 dias', 'Qualidade disponível no conteúdo', 'Suporte por e-mail'], false),
      ('ACESSO MENSAL', 'R\$ 19,90', '/ mês', 'A opção prática para aproveitar o mês todo.',
        ['Acesso por 30 dias', 'Compatível com dispositivos suportados', 'Suporte prioritário'], true),
      ('PASSE ANUAL', 'R\$ 149,90', '/ ano', 'Mais comodidade com uma assinatura anual.',
        ['Acesso por 12 meses', 'Atualizações do aplicativo', 'Suporte dedicado'], false),
    ];
    return _section(pad, 'PLANOS E ASSINATURAS', 'Escolha o plano ideal',
      'Preços demonstrativos. Configure cobrança, impostos, termos e renovação antes de publicar.',
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        itemCount: plans.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: wide ? 3 : 1, crossAxisSpacing: 15, mainAxisSpacing: 15,
          mainAxisExtent: 300,
        ),
        itemBuilder: (_, i) {
          final p = plans[i];
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: p.$6 ? const Color(0xFF241B2B) : panel,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: p.$6 ? pink : Colors.white12, width: p.$6 ? 1.5 : 1),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(p.$1, style: TextStyle(color: p.$6 ? pink : green, fontSize: 10, fontWeight: FontWeight.w900)),
                const Spacer(),
                if (p.$6) _pill('MAIS ESCOLHIDO', pink),
              ]),
              const SizedBox(height: 18),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(p.$2, style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w900)),
                Padding(padding: const EdgeInsets.only(bottom: 5),
                  child: Text(p.$3, style: const TextStyle(color: muted, fontSize: 11))),
              ]),
              const SizedBox(height: 10),
              Text(p.$4, style: const TextStyle(color: muted, fontSize: 11, height: 1.5)),
              const SizedBox(height: 14),
              for (final item in p.$5)
                Padding(padding: const EdgeInsets.only(bottom: 9), child: Row(children: [
                  const Icon(Icons.check_circle, color: green, size: 14),
                  const SizedBox(width: 8),
                  Expanded(child: Text(item, style: const TextStyle(fontSize: 11))),
                ])),
              const Spacer(),
              SizedBox(width: double.infinity, child: FilledButton(
                onPressed: () => notice('Plano ${p.$1}: conecte seu checkout seguro.'),
                style: FilledButton.styleFrom(
                  backgroundColor: p.$6 ? pink : panel2,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
                ),
                child: Text(p.$6 ? 'Assinar agora' : 'Escolher plano',
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
              )),
            ]),
          );
        },
      ),
    );
  }

  Widget _faq(double pad) {
    const questions = [
      ('Como faço para instalar o aplicativo?',
        'Escolha seu dispositivo, baixe o instalador oficial e siga as instruções exibidas. Verifique os requisitos antes da instalação.'),
      ('Em quais dispositivos posso usar?',
        'A compatibilidade depende da versão disponibilizada. Consulte a seção de downloads e os requisitos do seu aparelho.'),
      ('Como funciona o pagamento?',
        'O pagamento deverá ser realizado por um provedor seguro integrado ao site. Esta demonstração ainda não processa cobranças.'),
      ('Como entro em contato com o suporte?',
        'Adicione aqui seu e-mail, WhatsApp comercial ou central de atendimento oficial.'),
    ];
    return _section(pad, 'CENTRAL DE AJUDA', 'Dúvidas frequentes', '',
      Column(children: List.generate(questions.length, (i) {
        final opened = faqOpen == i;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(10)),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              initiallyExpanded: opened,
              onExpansionChanged: (v) => setState(() => faqOpen = v ? i : -1),
              title: Text(questions[i].$1,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              iconColor: pink, collapsedIconColor: muted,
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [Align(alignment: Alignment.centerLeft,
                child: Text(questions[i].$2,
                  style: const TextStyle(color: muted, fontSize: 12, height: 1.6)))],
            ),
          ),
        );
      })),
    );
  }

  Widget _section(double pad, String eyebrow, String title, String subtitle, Widget child) =>
      Padding(
        padding: EdgeInsets.fromLTRB(pad, 42, pad, 42),
        child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(eyebrow, style: const TextStyle(color: green, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -.5)),
            if (subtitle.isNotEmpty) ...[
              const SizedBox(height: 7),
              Text(subtitle, style: const TextStyle(color: muted, fontSize: 12, height: 1.5)),
            ],
            const SizedBox(height: 22),
            child,
          ]),
        )),
      );

  Widget _footer(bool wide, double pad) => Container(
    color: const Color(0xFF080B12),
    padding: EdgeInsets.fromLTRB(pad, 28, pad, 25),
    child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1280),
      child: Column(children: [
        Row(children: [
          _logo(), const Spacer(),
          _smallButton('Falar com suporte', true, () => notice('Configure seu canal de suporte.')),
        ]),
        const SizedBox(height: 25),
        if (wide) Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Expanded(flex: 2, child: Text(
            'Sua plataforma de entretenimento em um só lugar.\\nConteúdo, tecnologia e uma experiência simples.',
            style: TextStyle(color: muted, fontSize: 11, height: 1.6))),
          _footerCol('NAVEGAÇÃO', ['Início', 'Catálogo', 'Planos']),
          _footerCol('APLICATIVO', ['Android', 'Smart TV', 'Computadores']),
          _footerCol('INFORMAÇÕES', ['Termos de uso', 'Privacidade', 'Contato']),
        ]) else const Text('Entretenimento com praticidade e suporte.',
          style: TextStyle(color: muted, fontSize: 11)),
        const SizedBox(height: 25),
        const Divider(color: Colors.white12),
        const SizedBox(height: 10),
        const Wrap(alignment: WrapAlignment.spaceBetween, spacing: 20, runSpacing: 8, children: [
          Text('© 2026 CineWave. Todos os direitos reservados.',
            style: TextStyle(color: muted, fontSize: 10)),
          Text('Termos de uso  •  Privacidade  •  Ajuda',
            style: TextStyle(color: muted, fontSize: 10)),
        ]),
      ]),
    )),
  );

  Widget _footerCol(String title, List<String> items) => Expanded(
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10)),
      const SizedBox(height: 10),
      for (final item in items)
        Padding(padding: const EdgeInsets.only(bottom: 7),
          child: Text(item, style: const TextStyle(color: muted, fontSize: 10))),
    ]),
  );
}

class _FeatureMini extends StatelessWidget {
  final String icon, text;
  const _FeatureMini(this.icon, this.text);
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Text(icon, style: const TextStyle(color: green, fontWeight: FontWeight.bold, fontSize: 13)),
    const SizedBox(width: 6),
    Text(text, style: const TextStyle(color: muted, fontSize: 10)),
  ]);
}

class _Requirement extends StatelessWidget {
  final String title, desc;
  const _Requirement(this.title, this.desc);
  @override
  Widget build(BuildContext context) => SizedBox(width: 210, child: Row(
    crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.verified_user_outlined, color: green, size: 16),
      const SizedBox(width: 8),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11)),
        const SizedBox(height: 3),
        Text(desc, style: const TextStyle(color: muted, fontSize: 10, height: 1.4)),
      ])),
    ],
  ));
}
