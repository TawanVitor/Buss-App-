import 'package:flutter/material.dart';

void main() {
  runApp(const BussApp());
}

class BussApp extends StatefulWidget {
  const BussApp({super.key});

  @override
  State<BussApp> createState() => _BussAppState();
}

class _BussAppState extends State<BussApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else if (_themeMode == ThemeMode.dark) {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.dark;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buss',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: const Color(0xFF4338CA), // Indigo
          onPrimary: Colors.white,
          secondary: const Color(0xFF84CC16), // Lime
          onSecondary: Colors.white,
          error: Colors.red,
          onError: Colors.white,
          background: const Color(0xFFF8FAFC),
          onBackground: const Color(0xFF475569), // Gray
          surface: Colors.white,
          onSurface: const Color(0xFF475569), // Gray
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4338CA),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF84CC16),
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: const Color(0xFF4338CA),
          onPrimary: Colors.white,
          secondary: const Color(0xFF84CC16),
          onSecondary: Colors.black,
          error: Colors.red,
          onError: Colors.white,
          background: const Color(0xFF181A20),
          onBackground: Colors.white,
          surface: const Color(0xFF23263A),
          onSurface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4338CA),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF84CC16),
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: _themeMode,
      home: OnboardingFlow(onThemeToggle: _toggleTheme, themeMode: _themeMode),
    );
  }
}

// Onboarding Flow
class OnboardingFlow extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final ThemeMode themeMode;
  const OnboardingFlow({
    super.key,
    required this.onThemeToggle,
    required this.themeMode,
  });

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int _page = 0;
  bool _lgpdAccepted = false;

  void _next() {
    setState(() {
      _page++;
    });
  }

  void _acceptLGPD(bool? value) {
    setState(() {
      _lgpdAccepted = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _OnboardingPage(
        title: 'Bem-vindo ao Buss!',
        description:
            'Registre e visualize suas rotas de ônibus facilmente. Ideal para estudantes que dependem de transporte público.',
        icon: Icons.directions_bus,
        color: Theme.of(context).colorScheme.primary,
        onNext: _next,
        onThemeToggle: widget.onThemeToggle,
        themeMode: widget.themeMode,
      ),
      _OnboardingPage(
        title: 'Como funciona?',
        description:
            'Cadastre manualmente suas rotas, horários, trajetos e paradas. A localização é opcional e você pode adicionar quantas rotas quiser!',
        icon: Icons.route,
        color: Theme.of(context).colorScheme.secondary,
        onNext: _next,
        onThemeToggle: widget.onThemeToggle,
        themeMode: widget.themeMode,
      ),
      _LGPDPage(
        accepted: _lgpdAccepted,
        onAccept: _acceptLGPD,
        onContinue: _lgpdAccepted
            ? () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => RouteListPage(
                      onThemeToggle: widget.onThemeToggle,
                      themeMode: widget.themeMode,
                    ),
                  ),
                );
              }
            : null,
        onThemeToggle: widget.onThemeToggle,
        themeMode: widget.themeMode,
      ),
    ];

    return pages[_page];
  }
}

class _OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onNext;
  final VoidCallback onThemeToggle;
  final ThemeMode themeMode;

  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onNext,
    required this.onThemeToggle,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
              color: Theme.of(context).colorScheme.secondary,
            ),
            tooltip: 'Trocar tema',
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: color),
              const SizedBox(height: 32),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: onNext,
                child: const Text('Próximo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LGPDPage extends StatelessWidget {
  final bool accepted;
  final ValueChanged<bool?> onAccept;
  final VoidCallback? onContinue;
  final VoidCallback onThemeToggle;
  final ThemeMode themeMode;

  const _LGPDPage({
    required this.accepted,
    required this.onAccept,
    required this.onContinue,
    required this.onThemeToggle,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LGPD'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
              color: Theme.of(context).colorScheme.secondary,
            ),
            tooltip: 'Trocar tema',
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.privacy_tip,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 32),
            Text(
              'Termos de Privacidade (LGPD)',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  'Este aplicativo armazena apenas as rotas, horários e paradas que você cadastrar manualmente. Nenhum dado pessoal sensível é coletado ou compartilhado. '
                  'Ao continuar, você concorda com o uso das informações fornecidas para funcionamento do app, conforme a Lei Geral de Proteção de Dados (LGPD).',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: accepted,
                  onChanged: onAccept,
                  activeColor: Theme.of(context).colorScheme.primary,
                ),
                const Expanded(
                  child: Text(
                    'Li e aceito os termos de privacidade',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: onContinue,
              child: const Text('Continuar'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- App principal abaixo ---

class BusRoute {
  String name;
  String from;
  String to;
  String time;
  List<String> stops;

  BusRoute({
    required this.name,
    required this.from,
    required this.to,
    required this.time,
    required this.stops,
  });
}

class RouteListPage extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final ThemeMode themeMode;
  const RouteListPage({
    super.key,
    required this.onThemeToggle,
    required this.themeMode,
  });

  @override
  State<RouteListPage> createState() => _RouteListPageState();
}

class _RouteListPageState extends State<RouteListPage> {
  final List<BusRoute> _routes = [];

  @override
  void initState() {
    super.initState();
    // Primeira execução: adiciona rota padrão
    if (_routes.isEmpty) {
      _routes.add(
        BusRoute(
          name: 'Casa → Campus',
          from: 'Casa',
          to: 'Campus',
          time: '07:00',
          stops: ['Ponto 1', 'Ponto 2'],
        ),
      );
    }
  }

  void _addRoute(BusRoute route) {
    setState(() {
      _routes.add(route);
    });
  }

  void _editRoute(int index, BusRoute route) {
    setState(() {
      _routes[index] = route;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Cor mais clara para destaque (Indigo 400 no claro, #343437 no escuro)
    final highlightColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF343437)
        : const Color.fromRGBO(40, 41, 136, 1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Rotas'),
        actions: [
          IconButton(
            icon: Icon(
              widget.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
              color: Theme.of(context).colorScheme.secondary,
            ),
            tooltip: 'Trocar tema',
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
      body: _routes.isEmpty
          ? const Center(child: Text('Nenhuma rota cadastrada.'))
          : ListView.builder(
              itemCount: _routes.length,
              itemBuilder: (context, index) {
                final route = _routes[index];
                return Card(
                  color: highlightColor,
                  child: ListTile(
                    leading: Icon(
                      Icons.directions_bus,
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary, // Verde da paleta
                    ),
                    title: Text(
                      route.name,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'De: ${route.from}  Para: ${route.to}\nHorário: ${route.time}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        if (route.stops.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              'Paradas: ${route.stops.join(', ')}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white),
                      tooltip: 'Editar',
                      onPressed: () async {
                        final edited = await Navigator.push<BusRoute>(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddRoutePage(
                              initialRoute: route,
                              isEditing: true,
                            ),
                          ),
                        );
                        if (edited != null) {
                          _editRoute(index, edited);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newRoute = await Navigator.push<BusRoute>(
            context,
            MaterialPageRoute(builder: (context) => const AddRoutePage()),
          );
          if (newRoute != null) {
            _addRoute(newRoute);
          }
        },
        child: const Icon(Icons.add),
        tooltip: 'Adicionar rota',
      ),
    );
  }
}

class AddRoutePage extends StatefulWidget {
  final BusRoute? initialRoute;
  final bool isEditing;
  const AddRoutePage({super.key, this.initialRoute, this.isEditing = false});

  @override
  State<AddRoutePage> createState() => _AddRoutePageState();
}

class _AddRoutePageState extends State<AddRoutePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _timeController = TextEditingController();
  final List<TextEditingController> _stopsControllers = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialRoute != null) {
      _nameController.text = widget.initialRoute!.name;
      _fromController.text = widget.initialRoute!.from;
      _toController.text = widget.initialRoute!.to;
      _timeController.text = widget.initialRoute!.time;
      for (final stop in widget.initialRoute!.stops) {
        final controller = TextEditingController(text: stop);
        _stopsControllers.add(controller);
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _fromController.dispose();
    _toController.dispose();
    _timeController.dispose();
    for (final c in _stopsControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _addStopField() {
    setState(() {
      _stopsControllers.add(TextEditingController());
    });
  }

  void _removeStopField(int index) {
    setState(() {
      _stopsControllers[index].dispose();
      _stopsControllers.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Editar Rota' : 'Nova Rota'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nome da rota'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o nome' : null,
              ),
              TextFormField(
                controller: _fromController,
                decoration: const InputDecoration(labelText: 'Origem'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe a origem' : null,
              ),
              TextFormField(
                controller: _toController,
                decoration: const InputDecoration(labelText: 'Destino'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o destino' : null,
              ),
              TextFormField(
                controller: _timeController,
                decoration: const InputDecoration(
                  labelText: 'Horário (ex: 07:00)',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o horário' : null,
                keyboardType: TextInputType.datetime,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text(
                    'Paradas:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    tooltip: 'Adicionar parada',
                    onPressed: _addStopField,
                  ),
                ],
              ),
              ..._stopsControllers.asMap().entries.map((entry) {
                final idx = entry.key;
                final controller = entry.value;
                return Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        decoration: InputDecoration(
                          labelText: 'Parada ${idx + 1}',
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                      tooltip: 'Remover parada',
                      onPressed: () => _removeStopField(idx),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final stops = _stopsControllers
                        .map((c) => c.text)
                        .where((s) => s.trim().isNotEmpty)
                        .toList();
                    Navigator.pop(
                      context,
                      BusRoute(
                        name: _nameController.text,
                        from: _fromController.text,
                        to: _toController.text,
                        time: _timeController.text,
                        stops: stops,
                      ),
                    );
                  }
                },
                child: Text(widget.isEditing ? 'Salvar alterações' : 'Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
