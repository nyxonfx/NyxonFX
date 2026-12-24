import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'edge_panel.dart';
import 'nyx_platform.dart';
import 'nyx_settings_page.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The animated splash: the app icon appears first, its glow and the name
/// follow, and a bar fills; then [onDone].
class NyxSplash extends StatefulWidget {
  const NyxSplash({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<NyxSplash> createState() => _NyxSplashState();
}

class _NyxSplashState extends State<NyxSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  );

  @override
  void initState() {
    super.initState();
    _c.forward().whenComplete(() {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    Animation<double> part(
      double a,
      double b, [
      Curve curve = Curves.easeOut,
    ]) => CurvedAnimation(
      parent: _c,
      curve: Interval(a, b, curve: curve),
    );
    final icon = part(0, 0.4, Curves.easeOutBack);
    final glow = part(0.25, 0.65);
    final name = part(0.45, 0.8);
    final bar = part(0.4, 1, Curves.easeInOut);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NyxBackground(
        child: Center(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Opacity(
                  opacity: icon.value.clamp(0, 1),
                  child: Transform.scale(
                    scale: 0.4 + 0.6 * icon.value,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.6 * glow.value),
                            blurRadius: 80 * glow.value,
                            spreadRadius: 10 * glow.value,
                          ),
                        ],
                      ),
                      child: const NyxLogo(size: 150, glow: false),
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                Opacity(
                  opacity: name.value,
                  child: Transform.translate(
                    offset: Offset(0, 12 * (1 - name.value)),
                    child: const NyxWordmark(size: 34),
                  ),
                ),
                const SizedBox(height: 24),
                Opacity(
                  opacity: name.value,
                  child: Container(
                    width: 220,
                    height: 10,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: accent.withValues(alpha: 0.5)),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: bar.value,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: LinearGradient(
                              colors: [
                                NyxColors.good,
                                accent,
                                NyxColors.firefoxViolet,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(color: accent, blurRadius: 8),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The first-run screen: the rules to accept, the permissions to allow
/// (the VPN, notifications, running in the background), and on a Samsung
/// phone the required Edge panel step. Accept & Continue once the rules
/// are accepted (and the Edge panel confirmed on a Samsung phone).
class NyxRulesPage extends StatefulWidget {
  const NyxRulesPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<NyxRulesPage> createState() => _NyxRulesPageState();
}

class _NyxRulesPageState extends State<NyxRulesPage>
    with WidgetsBindingObserver {
  bool _accepted = false;
  bool _samsung = false;
  NyxPermissions _perms = const NyxPermissions(false, false, false);
  Timer? _recheck;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    NyxPlatform.isSamsung().then((v) {
      if (mounted) setState(() => _samsung = v);
    });
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _recheck?.cancel();
    super.dispose();
  }

  /// Back from a system dialog or settings page: what is allowed now.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final p = await NyxPlatform.permissions();
    if (mounted) setState(() => _perms = p);
  }

  /// A permission prompt answers in a moment; look again shortly after.
  void _soon() {
    _recheck?.cancel();
    _recheck = Timer(const Duration(milliseconds: 1500), _refresh);
  }

  bool get _canContinue =>
      _accepted && (!_samsung || widget.settings.edgePanelConfirmed);

  void _continue() => widget.settings.update(nyxOnboarded: true);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NyxBackground(
        child: SafeArea(
          child: ListenableBuilder(
            listenable: widget.settings,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
              children: [
                Row(
                  children: [
                    const Spacer(),
                    const NyxLogo(size: 54),
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: NyxLanguageSwitch(settings: widget.settings),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l.nyxBeforeYouStart,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: accent,
                    shadows: [Shadow(color: accent, blurRadius: 16)],
                  ),
                ),
                const SizedBox(height: 18),
                NyxGlass(
                  skew: -0.08,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _title(l.nyxTermsTitle),
                      for (final (i, rule) in [
                        l.nyxRule1,
                        l.nyxRule2,
                        l.nyxRule3,
                        l.nyxRule4,
                      ].indexed)
                        _Rule(number: i + 1, text: rule),
                      CheckboxListTile(
                        value: _accepted,
                        onChanged: (v) =>
                            setState(() => _accepted = v ?? false),
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          l.nyxAcceptTerms,
                          style: const TextStyle(color: NyxColors.text),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                NyxGlass(
                  skew: -0.08,
                  padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _title(l.nyxPermissions),
                      _Permission(
                        icon: Icons.vpn_key_rounded,
                        title: l.nyxPermVpn,
                        allowed: _perms.vpn,
                        onAllow: () async {
                          await NyxPlatform.requestVpn();
                          await _refresh();
                        },
                      ),
                      _Permission(
                        icon: Icons.notifications_active_outlined,
                        title: l.nyxPermNotifications,
                        allowed: _perms.notifications,
                        onAllow: () async {
                          await NyxPlatform.requestNotifications();
                          _soon();
                        },
                      ),
                      _Permission(
                        icon: Icons.battery_saver_outlined,
                        title: l.nyxPermBackground,
                        allowed: _perms.battery,
                        onAllow: () async {
                          await NyxPlatform.requestIgnoreBattery();
                          _soon();
                        },
                      ),
                    ],
                  ),
                ),
                if (_samsung) ...[
                  const SizedBox(height: 16),
                  EdgePanelCard(
                    required: true,
                    confirmed: widget.settings.edgePanelConfirmed,
                    onConfirmed: (v) =>
                        widget.settings.update(edgePanelConfirmed: v),
                  ),
                ],
                const SizedBox(height: 22),
                NyxButton(
                  filled: true,
                  label: l.nyxAcceptContinue,
                  onPressed: _canContinue ? _continue : null,
                ),
                if (!_canContinue)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _accepted ? l.nyxEdgeNeeded : l.nyxAcceptNeeded,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 13,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: NyxColors.text,
      ),
    ),
  );
}

class _Rule extends StatelessWidget {
  const _Rule({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Text(
              '$number.',
              style: const TextStyle(
                color: NyxColors.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 10),
            Icon(Icons.check_circle_rounded, color: accent, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: const TextStyle(color: NyxColors.text)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Permission extends StatelessWidget {
  const _Permission({
    required this.icon,
    required this.title,
    required this.allowed,
    required this.onAllow,
  });

  final IconData icon;
  final String title;
  final bool allowed;
  final Future<void> Function() onAllow;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: accent),
      title: Text(title, style: const TextStyle(color: NyxColors.text)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            allowed ? l.nyxAllowed : l.nyxAllow,
            style: TextStyle(color: allowed ? NyxColors.good : accent),
          ),
          Switch(value: allowed, onChanged: allowed ? null : (_) => onAllow()),
        ],
      ),
      onTap: allowed ? null : onAllow,
    );
  }
}
