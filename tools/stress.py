#!/usr/bin/env python3
"""Writes a large package of inputs for tools/benchmark.py.

  tools/stress.py [--profile dart35] [--size small|medium|large]
                  [--without json] [--out FOLDER]

A profile (example/stress/profiles/*.json) names the Dart version and the
generator versions. The package is the showcase of example/stress plus
generated libraries, and only uses what those versions support. In the showcase,
the lines from "//#if feature" to "//#endif" are left out when the feature is
not supported. The same arguments always give the same files.
"""
import argparse
import json
import pathlib
import random
import re
import shutil

ROOT = pathlib.Path(__file__).resolve().parent.parent
EXAMPLE = ROOT / "example/stress"
SIZES = {"small": 50, "medium": 400, "large": 1500}
# Percent of the libraries for each folder of lib/gen.
SHARES = {"freezed": 36, "json": 28, "retrofit": 16, "plain": 8, "envied": 9, "envied_random": 3}
# The generator that a folder is for.
FOLDERS = {"freezed": "freezed", "json": "json_serializable", "retrofit": "retrofit_generator",
           "envied": "envied_generator", "envied_random": "envied_generator"}
# The first versions that can generate a feature. "dart" is the SDK.
FEATURES = {
    "with_freezed": {"freezed": "2.2.0"},
    "sealed": {"dart": "3.0", "freezed": "2.4.1"},
    "records": {"dart": "3.0", "freezed": "2.4.1"},
    # Older versions call toJson() on enums and DateTime, which does not compile.
    "enum_query": {"retrofit_generator": "7.0.7"},
    "json_records": {"dart": "3.0", "json_serializable": "6.7.0"},
    "include_from_json": {"json_serializable": "6.6.0"},
    "constructor_option": {"json_serializable": "6.6.0"},
    "default_value": {"envied_generator": "0.3.0+3"},
    "optional": {"envied_generator": "0.5.0"},
    "decimals": {"envied_generator": "0.5.0"},
    "obfuscated_decimals": {"envied_generator": "0.5.2"},
    "uri_date_enum": {"envied_generator": "0.5.2"},
    "raw_string": {"envied_generator": "0.5.4"},
    "random_seed": {"envied_generator": "1.0.0"},
}
# The annotations and types that drr 0.3.0 added, by the first version of
# retrofit_generator that writes code that compiles. "drr" is the release of
# tools/benchmark.py --tag.
FEATURES.update({name: {"drr": "0.3.0", "retrofit_generator": first, **more}
                 for name, first, more in (
    ("retrofit_full", "4.2.0", {}),
    ("return_enum", "7.0.7", {}),
    ("prevent_null", "8.0.0", {}),
    ("protobuf", "8.0.0", {"dart": "3.0"}),
    ("object", "8.0.2", {}),
    ("generic_factory", "8.0.5", {}),
    ("extras_parameter", "8.1.0", {}),
    ("date_parts", "8.1.1", {}),
    ("enum_parts", "8.2.0", {}),
    ("big_int", "8.2.1", {}),
    ("typed_extras", "9.1.0", {}),
    ("nullable_files", "9.1.4", {}),
)})
# Showcase files that need features. The others work with every version.
SHOWCASE = {
    "lib/showcase/freezed/modern.dart": ["sealed", "records"],
    "lib/showcase/json/catalog.dart": ["include_from_json"],
    "lib/showcase/json/events.dart": ["with_freezed", "include_from_json"],
    "lib/showcase/envied/shop_env.dart": ["uri_date_enum", "raw_string", "random_seed"],
    **{f"lib/showcase/retrofit/{stem}.dart": ["retrofit_full"] for stem in
       ("kinds", "lookup", "wire", "requests_api", "transfer_api", "extras_api", "parsers_api")},
    "lib/showcase/retrofit/proto.dart": ["protobuf"],
    "lib/showcase/retrofit/proto_api.dart": ["protobuf"],
}
# Showcase libraries that lib/gen/retrofit also has copies of, with other names.
RETROFIT_COPIES = ["requests_api", "transfer_api", "extras_api", "parsers_api", "proto_api"]
# Packages of the pubspec, by the generator that needs them. None: always.
DEPENDENCIES = {"collection": None, "dio": "retrofit_generator", "envied": "envied_generator",
                "freezed_annotation": None, "json_annotation": None, "meta": None,
                "retrofit": "retrofit_generator", "http_parser": "retrofit_generator",
                "built_collection": "retrofit_generator", "protobuf": "retrofit_generator"}
NOUNS = ("Book Author Order Shelf Member Loan Publisher Invoice Review Series "
         "Coupon Parcel Branch Clerk Event Wishlist").split()
# The library that the incremental case of benchmark.py changes.
EDIT_FILE = "lib/gen/freezed/m0000.dart"
EDIT_LINE = "const factory Book0000Node({\n"


def version(text):
    return tuple(int(part) for part in re.findall(r"\d+", text))


def supports(profile, feature):
    have = {"dart": profile["dart"], "drr": profile.get("drr", "999"), **profile["generators"]}
    return all(name in have and version(have[name]) >= version(first)
               for name, first in FEATURES[feature].items())


def load_profile(name):
    profile = json.loads((EXAMPLE / f"profiles/{name}.json").read_text())
    return {"name": name, **profile}


def pubspec(profile):
    generators, pins = profile["generators"], profile.get("pins", {})
    dart = version(profile["dart"])
    sdk = f">={profile['dart']}.0 <{3 if dart[0] == 2 else 4}.0.0"
    main = {name: pins.get(name, "any") for name, need in DEPENDENCIES.items()
            if need is None or need in generators}
    # protobuf 3 needs Dart 2.19, and only Dart 3 packages use it here.
    if dart[0] < 3:
        main.pop("protobuf", None)
    dev = {name: value for name, value in pins.items() if name not in DEPENDENCIES}
    dev = {"analyzer": "any", "build_runner": "any", **dev, **generators}
    lines = ["name: stress_app", "description: Stress test and benchmark inputs for drr.",
             "publish_to: none", "environment:", f'  sdk: "{sdk}"']
    for title, entries in (("dependencies", main), ("dev_dependencies", dev)):
        lines += ["", f"{title}:"] + [f"  {k}: {v}" for k, v in sorted(entries.items())]
    return "\n".join(lines) + "\n"


def name(i):
    return f"{NOUNS[i % len(NOUNS)]}{i:04d}"


def shared():
    return """// Types that many libraries use. No generator touches this library.

enum Shade { light, dark, sepia }

mixin Tagged {}

abstract class Named {}

typedef Label = String Function(int value);

class Money {
  const Money(this.cents);

  factory Money.fromJson(Map<String, dynamic> json) =>
      Money(json['cents'] as int);

  final int cents;

  Map<String, dynamic> toJson() => {'cents': cents};
}
"""


def scalar(rng):
    return rng.choice(["int", "String", "double", "bool", "DateTime", "num", "Duration", "Uri"])


def fields(rng, count, indent="    "):
    out = []
    for i in range(count):
        t = scalar(rng)
        kind = rng.randrange(6)
        doc = f"{indent}/// The {t} number {i}.\n" if rng.random() < 0.15 else ""
        value = {"int": str(rng.randrange(-9, 99)), "String": f"'v{i}'", "double": "1.5",
                 "bool": "true", "num": "7", "Duration": "Duration(seconds: 3)"}.get(t)
        line = [f"required {t} f{i},", f"{t}? f{i},",
                f"@Default({value}) {t} f{i}," if value else f"{t}? f{i},",
                f"required List<{t}> f{i},", f"Map<String, {t}>? f{i},",
                f"required {t}? f{i},"][kind]
        out.append(doc + indent + line)
    return "\n".join(out)


def modifier(p, word="sealed"):
    return word + " " if supports(p, word) else ""


def freezed_single(rng, n, p):
    return f"""/// A {n} record.
@freezed
class {n}Info with _${n}Info {{
  const factory {n}Info({{
{fields(rng, rng.randrange(4, 14))}
  }}) = _{n}Info;
}}
"""


def freezed_union(rng, n, p):
    return f"""@freezed
{modifier(p)}class {n}State with _${n}State {{
  const factory {n}State.idle(int id, {{String? note}}) = {n}Idle;
  // A comment before a constructor.
  const factory {n}State.busy(int id, {{required String note, double? progress}}) =
      {n}Busy;
  const factory {n}State.done(int id, {{String? note, List<int>? results}}) = {n}Done;
  const factory {n}State.empty() = {n}Gone;
}}
"""


def freezed_generic(rng, n, p):
    return f"""@freezed
class {n}Page<T, K extends num> with _${n}Page<T, K> {{
  const factory {n}Page(
    List<T> items, {{
    T? selected,
    K? cursor,
    Map<K, List<T>>? groups,
    @Default({rng.randrange(1, 50)}) int limit,
  }}) = _{n}Page<T, K>;
}}

@freezed
class {n}PageHolder with _${n}PageHolder {{
  const factory {n}PageHolder({n}Page<String, int> page) = _{n}PageHolder;
}}
"""


def freezed_collections(rng, n, p):
    return f"""@freezed
class {n}Index with _${n}Index {{
  const factory {n}Index({{
    required List<List<int>> matrix,
    required Set<String> keys,
    Iterable<double>? values,
    @Default(<String, List<int>>{{'a': [{rng.randrange(9)}]}}) Map<String, List<int>> nested,
    @Default(<Shade>[Shade.dark]) List<Shade> shades,
    List<Map<String, Set<int?>>>? deep,
  }}) = _{n}Index;
}}
"""


def freezed_private(rng, n, p):
    return f"""@freezed
class {n}Cart with _${n}Cart {{
  const {n}Cart._();

  @Assert('total >= 0', 'no negative total')
  const factory {n}Cart({{
    required int total,
    String? coupon,
    @Deprecated('use coupon') String? code,
  }}) = _{n}Cart;

  static const limit = {rng.randrange(10, 99)};

  bool get isFull => total >= limit;
}}
"""


def freezed_mixins(rng, n, p):
    return f"""@freezed
class {n}Tag with _${n}Tag {{
  @With<Tagged>()
  const factory {n}Tag.print(String text, {{Shade? shade}}) = {n}PrintTag;
  @Implements<Named>()
  const factory {n}Tag.digital(String text, {{Label? label}}) = {n}DigitalTag;
}}
"""


def freezed_options(rng, n, p):
    return f"""@unfreezed
class {n}Draft with _${n}Draft {{
  factory {n}Draft({{
    required String text,
    required final int id,
    List<String>? lines,
  }}) = _{n}Draft;
}}

@Freezed(copyWith: false, equal: false, toStringOverride: false)
class {n}Stamp with _${n}Stamp {{
  const factory {n}Stamp([int? at, @Default('x') String by]) = _{n}Stamp;
}}
"""


def freezed_functions(rng, n, p):
    records = """    (int, String)? pair,
    required ({int x, int y}) point,
    required List<(int, Shade)> pairs,
""" if supports(p, "records") else ""
    return f"""@freezed
class {n}Shape with _${n}Shape {{
  const factory {n}Shape({{
{records}    void Function(int a, {{String? b}})? onChange,
    T Function<T>(T value)? pick,
    dynamic anything,
    Object? other,
    // An ordinary comment.
    /* block */ int? commented,
  }}) = _{n}Shape;
}}
"""


FREEZED = [freezed_single, freezed_union, freezed_generic, freezed_collections,
           freezed_private, freezed_mixins, freezed_options, freezed_functions]


def previous(i, depth=6):
    """The libraries that library [i] imports: chains of [depth]."""
    return [j for j in (i - 1, i - 2) if j >= 0 and j // depth == i // depth]


def freezed_library(i, p):
    rng = random.Random(f"freezed-{i}")
    n, before = name(i), previous(i)
    imports = "".join(f"import 'm{j:04d}.dart';\n" for j in before)
    links = "".join(f"    {name(j)}Node? link{k},\n" for k, j in enumerate(before))
    # Every node takes the nodes of the libraries before it: deep copy chains.
    node = f"""@freezed
class {n}Node with _${n}Node {{
  const factory {n}Node({{
    required int id,
{links}    @Default(Shade.light) Shade shade,
    Money? price,
  }}) = _{n}Node;
}}
"""
    picked = [FREEZED[(i * 3 + k) % len(FREEZED)](rng, n, p) for k in range(3)]
    return (
        "import 'package:freezed_annotation/freezed_annotation.dart';\n\n"
        f"import '../shared.dart';\n{imports}\npart 'm{i:04d}.freezed.dart';\n\n"
        + "\n".join([node, *picked])
    )


def plain_library(i):
    n = name(i)
    return f"""// Plain classes: no generator touches this library.

enum {n}Sort {{ newest, oldest }}

class {n}Row {{
  {n}Row(this.id);

  factory {n}Row.fromJson(Map<String, dynamic> json) =>
      {n}Row(json['id'] as int);

  final int id;

  Map<String, dynamic> toJson() => {{'id': id}};
}}

class {n}Box<T> {{
  {n}Box();

  factory {n}Box.fromJson(Map<String, dynamic> json) => {n}Box<T>();

  Map<String, dynamic> toJson() => {{}};
}}
"""


def retrofit_library(i, number, p):
    rng = random.Random(f"retrofit-{i}")
    n = name(i)
    plain, frozen = i % number["plain"], i % number.get("freezed", 1)
    row, sort = f"{name(plain)}Row", f"{name(plain)}Sort"
    base = rng.choice(["'https://books.example.com/v1'", "'https://books.example.com/it\\'s/'", ""])
    imports = f"import '../plain/p{plain:04d}.dart';\nimport '../shared.dart';\n"
    more = ""
    if "freezed" in number:
        imports = f"import '../freezed/m{frozen:04d}.dart';\n" + imports
        more += f"""
  @POST('/{n}/node')
  Future<void> addNode(@Body() {name(frozen)}Node node, @Query('dry') bool dry);
"""
    if "json" in number:
        d = i % number["json"]
        imports = f"import '../json/j{d:04d}.dart';\n" + imports
        dto, wrap = f"{name(d)}Dto", f"{name(d)}Reply"
        more += f"""
  @GET('/{n}/dto')
  Future<{dto}> dto();

  @GET('/{n}/dtos')
  Future<HttpResponse<List<{dto}>>> dtos(@Query('one') {dto} one);

  @POST('/{n}/dto')
  Future<{wrap}<{dto}>> send(@Body() {dto} body);

  @GET('/{n}/wrapped')
  Future<{wrap}<List<{dto}>>> wrapped();

  @PUT('/{n}/dto')
  Future<Map<String, {dto}>> replaceDtos(@Body(nullToAbsent: true) {dto}? body);
"""
    kinds = ["int", "String?", "bool?", "double"]
    enums = supports(p, "enum_query")
    if enums:
        kinds.append("DateTime?")
    queries = [f"    @Query('q{k}') {rng.choice(kinds)} q{k},"
               for k in range(rng.randrange(1, 5))]
    if enums:
        queries += [f"    @Query('sort') {sort} sort,", "    @Query('at') DateTime at,"]
        more += f"""
  @GET('/{n}/{{id}}/{{shade}}')
  Future<HttpResponse<{row}>> shaded(@Path('id') String key, @Path() Shade shade);
"""
    scalars = "\n".join(queries)
    # One class with @DioOptions first in every library: see requests_api.dart.
    options = f"""  @GET('/{n}/raw')
  Future<String> raw(@DioOptions() Options options);

""" if supports(p, "retrofit_full") else ""
    # The generated code uses jsonEncode and MediaType from these imports.
    return f"""import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

{imports}
part 'api{i:04d}.g.dart';

/// The {n} endpoints.
@RestApi({'baseUrl: ' + base if base else ''})
abstract class {n}Api {{
  factory {n}Api(Dio dio, {{String baseUrl}}) = _{n}Api;

{options}  @GET('/{n}')
  Future<List<{row}>> list(
{scalars} {{
    @Query('tags') List<String>? tags,
    @Query('page') int page = {rng.randrange(1, 9)},
    @Queries() Map<String, dynamic>? more,
    @Queries() {row}? row,
  }});

  @GET('/{n}/{{id}}')
  Future<{row}?> one(@Path() int id);

  @DELETE('/{n}/{{id}}')
  Future<void> remove(@Path('id') int id);

  @POST('/{n}')
  Future<bool> add(@Body() {row} row);

  @PUT('/{n}/map')
  Future<String> putMap(@Body(nullToAbsent: true) Map<String, dynamic> body);

  @PUT('/{n}/rows')
  Future<int> putRows(@Body() List<{row}> rows);

  @PATCH('/{n}/price')
  Future<{row}> price(@Body() Money? price);

  @POST('/{n}/form')
  Future<{row}> form(
    @Field() String title,
    @Field('count') int? count,
    @Field() List<int> sizes,
  );

  @POST('/{n}/cover')
  @MultiPart()
  Future<void> cover(
    @Part(contentType: 'image/png') File cover, {{
    @Part(name: 'extra', fileName: 'extra.png') File? extra,
    @Part() List<File>? pages,
    @Part(name: 'uploads') List<MultipartFile>? uploads,
  }});

  @POST('/{n}/parts')
  @MultiPart()
  Future<void> parts(
    @Part() String text,
    @Part(name: 'n') int number,
    @Part() {row} row,
    @Part() List<{row}> rows,
    @Part() List<String>? words,
    @Part() Map<String, int> counts,
    @Part(fileName: 'a.bin') List<int> bytes,
  );

  @GET('/{n}/box')
  Future<{name(plain)}Box<int>> box();

  @GET('/{n}/names')
  Future<Map<String, List<{row}>>> grouped();

  @GET('/{n}/counts')
  Future<List<int?>> counts();

  @GET('/{n}/stream')
  Stream<HttpResponse<String>> watch();
{more}}}
"""


def select(text, profile):
    """Without the "//#if" lines, and what they hold for missing features."""
    keep, out = True, []
    for line in text.splitlines(True):
        if line.startswith("//#if "):
            keep = supports(profile, line.split()[1])
        elif line.startswith("//#endif"):
            keep = True
        elif keep:
            out.append(line)
    return "".join(out)


def retrofit_copy(i, stem, p):
    """A showcase library with other class names and paths."""
    n = name(i)
    text = select((EXAMPLE / f"lib/showcase/retrofit/{stem}.dart").read_text(), p)
    for cls in re.findall(r"^abstract class (\w+)", text, re.M):
        text = re.sub(rf"\b{cls}\b", n + cls, text)
    text = re.sub(r"(?m)^import '(\w+\.dart)';", r"import '../../showcase/retrofit/\1';", text)
    text = text.replace(f"part '{stem}.g.dart';", f"part 'copy{i:04d}.g.dart';")
    return re.sub(r"(@(?:GET|POST|PUT|PATCH|DELETE|HEAD|OPTIONS)\(')/", rf"\1/{n}/", text)


def env_values(rng, i):
    """All values are invented."""
    word = "".join(rng.choice("abcdefghij XYZ_-.") for _ in range(rng.randrange(4, 24))).strip()
    return {
        "TITLE": word or "w",
        "FAKE_KEY": "fake-" + "".join(rng.choice("abc123") for _ in range(20)),
        "HOME_PAGE": f"https://books.example.com/{i}?q={rng.randrange(100)}",
        "SINCE": f"20{rng.randrange(10, 25)}-0{rng.randrange(1, 10)}-1{rng.randrange(10)}T08:00:00Z",
        "SHADE": rng.choice(["light", "dark", "sepia"]),
        "COUNT": str(rng.randrange(-500, 5000)),
        "RATE": f"{rng.randrange(100)}.{rng.randrange(1, 99)}",
        "ACTIVE": rng.choice(["true", "false"]),
        "GREETING": '"hello ${TITLE}"',
        "PRICE": "$" + str(rng.randrange(9)) + " each",
    }


# Dart field, variable of the .env file, type, needed feature.
ENV_FIELDS = [
    ("title", "TITLE", "String", None), ("fakeKey", "FAKE_KEY", "String", None),
    ("homePage", "HOME_PAGE", "Uri", "uri_date_enum"),
    ("since", "SINCE", "DateTime", "uri_date_enum"),
    ("shade", "SHADE", "Shade", "uri_date_enum"), ("count", "COUNT", "int", None),
    ("rate", "RATE", "double", "decimals"), ("active", "ACTIVE", "bool", None),
]


def envied_library(i, is_random, p):
    """A library and its .env file."""
    rng = random.Random(f"envied-{is_random}-{i}")
    n = name(i)
    stem = f"{'r' if is_random else 'e'}{i:04d}"
    env = f"env/{stem}.env"
    text = "# Invented values: nothing here is a secret.\n" + "".join(
        f"{k}={v}\n" for k, v in env_values(rng, i).items())
    plain = [f for f in ENV_FIELDS if not f[3] or supports(p, f[3])]
    hidden = [f for f in plain if f[2] != "double" or supports(p, "obfuscated_decimals")]

    def members(cls, chosen, final):
        out = []
        for field, variable, t, _ in chosen:
            const = "final" if final or t in ("Uri", "DateTime", "Shade") else "const"
            out.append(f"  @EnviedField(varName: '{variable}')\n"
                       f"  static {const} {t} {field} = _{cls}.{field};\n")
        return "".join(out)

    head = (f"import 'package:envied/envied.dart';\n\nimport '../shared.dart';\n\n"
            f"part '{stem}.g.dart';\n\n")
    if is_random:
        cls = f"{n}Secrets"
        code = (f"@Envied(path: '{env}', obfuscate: true)\nabstract class {cls} {{\n"
                + members(cls, hidden, True) + "}\n")
        return head + code, env, text
    cls = f"{n}Env"
    extra = [("", "GREETING", "const String greeting"), ("", "DRR_STRESS_VAR", "const String fromSystem")]
    if supports(p, "raw_string"):
        extra.append((", rawString: true, interpolate: false", "PRICE", "const String price"))
    if supports(p, "optional"):
        extra.append((", optional: true", "ABSENT", "const String? absent"))
    if supports(p, "default_value"):
        extra.append((f", defaultValue: {rng.randrange(99)}", "NOT_SET", "const int fallback"))
    if supports(p, "random_seed"):
        extra.append((f", obfuscate: true, randomSeed: {i + 11}", "COUNT", "final int hidden"))
    lines = "".join(
        f"  @EnviedField(varName: '{variable}'{options})\n"
        f"  static {declared} = _{cls}.{declared.split()[-1]};\n"
        for options, variable, declared in extra)
    code = f"@Envied(path: '{env}')\nabstract class {cls} {{\n" + members(cls, plain, False) + lines + "}\n"
    if supports(p, "random_seed"):
        sealed = f"{n}Sealed"
        code += (f"\n@Envied(path: '{env}', obfuscate: true, randomSeed: {i * 7 - 20})\n"
                 f"abstract class {sealed} {{\n" + members(sealed, hidden, True)
                 + "  @EnviedField(varName: 'ABSENT', optional: true)\n"
                   f"  static final String? absent = _{sealed}.absent;\n}}\n")
    return head + code, env, text


JSON_TYPES = ["int", "String", "double", "bool", "DateTime", "Uri", "Duration", "BigInt", "num",
              "List<int>", "Set<String>", "Map<String, DateTime>", "Map<int, String>",
              "Map<Shade, int>", "List<List<Money>>"]
JSON_OPTIONS = ["includeIfNull: false", "checked: true", "disallowUnrecognizedKeys: true",
                "anyMap: true", "createToJson: false", "createFactory: false",
                "explicitToJson: false", "constructor: 'named'"]


def json_library(i, p):
    rng = random.Random(f"json-{i}")
    n, before = name(i), previous(i)
    imports = "".join(f"import 'j{j:04d}.dart';\n" for j in before)
    links = "".join(f"  {name(j)}Dto? link{k};\n" for k, j in enumerate(before))
    rename = rng.choice(["snake", "kebab", "pascal", "screamingSnake", "none"])
    types = JSON_TYPES + (["(int, String)"] if supports(p, "json_records") else [])
    scalars = [(f"v{k}", rng.choice(types)) for k in range(rng.randrange(4, 14))]
    declared = "".join(f"  {t}{'?' if k % 2 else ''} {v};\n" for k, (v, t) in enumerate(scalars))
    arguments = ", ".join(f"{'' if k % 2 else 'required '}this.{v}"
                          for k, (v, _) in enumerate(scalars))
    ignore = ("includeFromJson: false, includeToJson: false"
              if supports(p, "include_from_json") else "ignore: true")
    parts = [f"""@JsonEnum(fieldRename: FieldRename.{rng.choice(['snake', 'kebab', 'pascal'])})
enum {n}Kind {{ paperBack, hardCover, @JsonValue('e-book') eBook }}

@JsonEnum(valueField: 'code')
enum {n}Code {{
  first(1),
  second(2);

  const {n}Code(this.code);

  final int code;
}}

class {n}Converter implements JsonConverter<Money, int> {{
  const {n}Converter();

  @override
  Money fromJson(int json) => Money(json);

  @override
  int toJson(Money object) => object.cents;
}}

String {n}Upper(String value) => value.toUpperCase();

/// The {n} data.
@JsonSerializable(fieldRename: FieldRename.{rename})
class {n}Dto {{
  {n}Dto({{{arguments}, this.kind = {n}Kind.eBook, this.code, this.price, this.label = '', this.secret}});

  factory {n}Dto.fromJson(Map<String, dynamic> json) => _${n}DtoFromJson(json);

{declared}{links}  @JsonKey(unknownEnumValue: {n}Kind.paperBack)
  {n}Kind kind;
  {n}Code? code;
  @{n}Converter()
  Money? price;
  @JsonKey(name: 'the_label', defaultValue: '', toJson: {n}Upper)
  String label;
  @JsonKey({ignore})
  String? secret;

  Map<String, dynamic> toJson() => _${n}DtoToJson(this);
}}
""", f"""@JsonSerializable(genericArgumentFactories: true)
class {n}Reply<T> {{
  {n}Reply(this.data, this.items, this.byName);

  factory {n}Reply.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _${n}ReplyFromJson(json, fromJsonT);

  final T? data;
  final List<T> items;
  final Map<String, T>? byName;

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _${n}ReplyToJson(this, toJsonT);
}}
"""]
    options = [o for o in JSON_OPTIONS
               if not o.startswith("constructor") or supports(p, "constructor_option")]
    for k in range(3):
        option = options[(i * 3 + k) % len(options)]
        cls = f"{n}Option{k}"
        constructor = f"{cls}.named" if "constructor" in option else cls
        factory = ("" if "createFactory" in option else
                   f"\n  factory {cls}.fromJson(Map<String, dynamic> json) =>\n"
                   f"      _${cls}FromJson(json);\n")
        to_json = ("" if "createToJson" in option else
                   f"\n  Map<String, dynamic> toJson() => _${cls}ToJson(this);\n")
        parts.append(f"""@JsonSerializable({option})
class {cls} {{
  {constructor}({{required this.id, this.note, this.tags = const ['new'], this.dto}});
{factory}
  @JsonKey(required: true, disallowNullValue: true)
  final int id;
  final String? note;
  final List<String> tags;
  final {n}Dto? dto;
{to_json}}}
""")
    header = "import 'package:json_annotation/json_annotation.dart';\n"
    part = f"part 'j{i:04d}.g.dart';\n"
    if i % 3 == 0 and "freezed" in p["generators"]:
        header = "import 'package:freezed_annotation/freezed_annotation.dart';\n"
        part = f"part 'j{i:04d}.freezed.dart';\n" + part
        key = rng.choice(["type", "kind"])
        case = rng.choice(["snake", "kebab", "pascal", "none"])
        parts.append(f"""@Freezed(unionKey: '{key}', unionValueCase: FreezedUnionCase.{case})
{modifier(p)}class {n}Change with _${n}Change {{
  const factory {n}Change.wasAdded({n}Dto dto) = {n}Added;
  const factory {n}Change.wasRemoved(
    @JsonKey(name: 'item_id') int id, {{
    @Default(false) bool isFinal,
    List<{n}Kind>? kinds,
  }}) = {n}Removed;

  factory {n}Change.fromJson(Map<String, dynamic> json) =>
      _${n}ChangeFromJson(json);
}}

@Freezed(genericArgumentFactories: true)
class {n}Slot<T> with _${n}Slot<T> {{
  const factory {n}Slot(T value, {{List<T>? more}}) = _{n}Slot<T>;

  factory {n}Slot.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _${n}SlotFromJson(json, fromJsonT);
}}
""")
    return f"{header}\nimport '../shared.dart';\n{imports}\n{part}\n" + "\n".join(parts)


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)


def env_file(path, text, profile):
    # envied_generator 0.5.4 splits a line at every "=" and then fails.
    if profile["generators"].get("envied_generator") == "0.5.4":
        text = re.sub(r"(?m)^([A-Z_]+=)(.*)$", lambda m: m[1] + m[2].replace("=", "-"), text)
    write(path, text)


def generate(profile, size, target, without=()):
    """Writes the package into [target]. Returns the number of libraries."""
    wanted = dict(profile["generators"])
    # Without json: no json inputs. The package stays in the pubspec.
    skipped = {"json_serializable"} if "json" in without else set()
    number = {folder: max(1, SIZES[size] * share // 100) for folder, share in SHARES.items()
              if folder == "plain" or (FOLDERS[folder] in wanted and FOLDERS[folder] not in skipped)}
    shutil.rmtree(target, ignore_errors=True)
    write(target / "pubspec.yaml", pubspec(profile))
    lock = EXAMPLE / "pubspec.lock"
    committed = EXAMPLE / "pubspec.yaml"
    if lock.exists() and committed.exists() and committed.read_text() == pubspec(profile):
        write(target / "pubspec.lock", lock.read_text())
    if "json" in number:
        write(target / "build.yaml", (EXAMPLE / "build.yaml").read_text())
    for folder in ("lib/showcase", "env"):
        for source in sorted((EXAMPLE / folder).rglob("*")):
            relative = str(source.relative_to(EXAMPLE))
            if not source.is_file() or source.name.endswith((".g.dart", ".freezed.dart")):
                continue
            kind = source.parent.name
            if folder != "env" and kind not in number:
                continue
            if all(supports(profile, f) for f in SHOWCASE.get(relative, [])):
                if folder == "env":
                    env_file(target / relative, source.read_text(), profile)
                else:
                    write(target / relative, select(source.read_text(), profile))
    gen = target / "lib/gen"
    write(gen / "shared.dart", shared())
    for i in range(number.get("freezed", 0)):
        write(gen / f"freezed/m{i:04d}.dart", freezed_library(i, profile))
    for i in range(number["plain"]):
        write(gen / f"plain/p{i:04d}.dart", plain_library(i))
    for i in range(number.get("retrofit", 0)):
        write(gen / f"retrofit/api{i:04d}.dart", retrofit_library(i, number, profile))
    copies = [stem for stem in RETROFIT_COPIES
              if all(supports(profile, f)
                     for f in SHOWCASE[f"lib/showcase/retrofit/{stem}.dart"])]
    if "retrofit" in number and copies:
        for i in range(max(len(copies), number["retrofit"] // 2)):
            write(gen / f"retrofit/copy{i:04d}.dart",
                  retrofit_copy(i, copies[i % len(copies)], profile))
    for folder, is_random in (("envied", False), ("envied_random", True)):
        for i in range(number.get(folder, 0)):
            code, env, values = envied_library(i, is_random, profile)
            write(gen / folder / f"{env[4:-4]}.dart", code)
            env_file(target / env, values, profile)
    for i in range(number.get("json", 0)):
        write(gen / f"json/j{i:04d}.dart", json_library(i, profile))
    return sum(1 for _ in (target / "lib").rglob("*.dart"))


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--profile", default="dart35")
    parser.add_argument("--size", choices=SIZES, default="small")
    parser.add_argument("--without", action="append", default=[], choices=["json"])
    parser.add_argument("--out", type=pathlib.Path)
    arguments = parser.parse_args()
    profile = load_profile(arguments.profile)
    target = arguments.out or ROOT / "local/stress" / f"{arguments.profile}-{arguments.size}"
    if arguments.out and target.exists() and not (target.is_dir() and not any(target.iterdir())):
        parser.error(f"{target} is not an empty folder")  # generate() would delete it
    total = generate(profile, arguments.size, target.resolve(), arguments.without)
    print(f"{total} libraries in {target}")


if __name__ == "__main__":
    main()
