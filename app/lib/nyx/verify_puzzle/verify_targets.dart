import '../public_configs.dart';
import '../public_configs_ui.dart' show configCountry;
import 'verify_puzzle.dart';

/// What the puzzle says about [c]: the country its name or host points
/// to, its protocol ("VLESS-Reality" for a Reality link) and last ping.
VerifyTarget verifyTargetOf(PublicConfig c) {
  final reality = (c.params['security'] ?? '') == 'reality';
  return VerifyTarget(
    country: configCountry(c.name, c.host),
    protocol: reality ? '${c.protocol.label}-Reality' : c.protocol.label,
    pingMs: c.pingMs,
  );
}
