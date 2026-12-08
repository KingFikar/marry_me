{{flutter_js}}
{{flutter_build_config}}
if (_flutter.buildConfig && _flutter.buildConfig.builds) {
  for (var i = 0; i < _flutter.buildConfig.builds.length; i++) {
    if (_flutter.buildConfig.builds[i].mainJsPath) {
      _flutter.buildConfig.builds[i].mainJsPath += '?v=202612082045';
    }
  }
}
_flutter.loader.load();
