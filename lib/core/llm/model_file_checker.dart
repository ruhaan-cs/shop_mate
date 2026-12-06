import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shop_mate/core/debug/error_reporter.dart';
import 'package:shop_mate/core/llm/model_file.dart';
import 'package:shop_mate/core/result/result.dart';

part 'model_file_checker.freezed.dart';

/// Where the model file is (or should be) and how big it is now.
@freezed
abstract class ModelFile with _$ModelFile {
  const factory ModelFile({
    /// Full path inside the app's documents directory.
    required String path,

    /// The app's bundle id, needed by the `devicectl` copy command.
    required String bundleId,

    /// Size on disk; null when the file doesn't exist.
    int? sizeBytes,
  }) = _ModelFile;
}

/// Looks for the model file. Doesn't read it.
class ModelFileChecker {
  Future<Result<ModelFile>> check() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final path = '${dir.path}/$kModelFileName';
      final file = File(path);
      final size = file.existsSync() ? file.lengthSync() : null;
      final info = await PackageInfo.fromPlatform();
      return Success(
        ModelFile(path: path, bundleId: info.packageName, sizeBytes: size),
      );
    } on Object catch (e, s) {
      reportError(e, s, reason: '[ModelFileChecker.check] failed');
      return const Failure(UnknownFailure());
    }
  }
}
