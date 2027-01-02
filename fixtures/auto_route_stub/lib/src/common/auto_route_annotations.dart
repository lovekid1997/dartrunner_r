class AutoRouterConfig {
  const AutoRouterConfig({
    this.replaceInRouteName = 'Page|Screen,Route',
    this.deferredLoading = false,
    this.generateForDir = const ['lib'],
    this.argsEquality = true,
  });
  final String? replaceInRouteName;
  final bool deferredLoading;
  final List<String> generateForDir;
  final bool argsEquality;
}

class RoutePage {
  const RoutePage({this.name, this.deferredLoading});
  final String? name;
  final bool? deferredLoading;
}

const routePage = RoutePage();

class PathParam {
  const PathParam([this.name]) : _inherited = false;
  const PathParam.inherit([this.name]) : _inherited = true;
  final String? name;
  // ignore: unused_field
  final bool _inherited;
}

const pathParam = PathParam();
const inheritPathParam = PathParam.inherit();

class QueryParam {
  const QueryParam([this.name]);
  final String? name;
}

const queryParam = QueryParam();

class UrlFragment {
  const UrlFragment._();
}

const urlFragment = UrlFragment._();
