// No-op in this stripped fork: flutter_gpu, flutter_gpu_shaders, hooks,
// hook/build.dart, and build/shaderbundles/diorama.shaderbundle were removed.
// Kept so existing CI workflows and local tools that invoke this script before
// `flutter analyze` continue to succeed without touching every caller.
import 'dart:io';

Future<void> main(List<String> args) async {
  stdout.writeln(
    'gen_shader_bundles: skipped (Flutter GPU shader bundles removed in this fork)',
  );
}
