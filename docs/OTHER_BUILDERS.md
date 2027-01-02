# Together with build_runner and other builders

`drr` only runs the generators in [SUPPORT.md](SUPPORT.md). Keep `build_runner` for
all others, and give it a configuration without the ported ones. Then neither tool
touches the files of the other. In `build.others.yaml`, turn off the builders that your project has:

```yaml
targets:
  $default:
    builders:
      # Those of your project that drr runs:
      freezed: {enabled: false}
      json_serializable: {enabled: false}
      # retrofit_generator, riverpod_generator, envied_generator:envied,
      # hive_generator, hive_ce_generator:hive_type_adapter_generator,
      # hive_ce_generator:hive_adapters_generator,
      # hive_ce_generator:hive_registrar_intermediate_generator,
      # hive_ce_generator:hive_registrar_generator,
      # mockito:mockBuilder, injectable_generator:injectable_builder,
      # injectable_generator:injectable_config_builder, flutter_gen_runner,
      # auto_route_generator:auto_route_generator,
      # auto_route_generator:auto_router_generator, go_router_builder

      # Writes the .g.dart files. Always needed here:
      source_gen:combining_builder: {enabled: false}

      # Options of your other builders: copy them from build.yaml.
```

```sh
dart run dartrunner_r build
dart run build_runner build --config=others --delete-conflicting-outputs
```

Leave `build.yaml` as it is: `drr` reads it.

## The asset graph

`build_runner` remembers its outputs in `.dart_tool/build`.
`drr` does not read or change that folder. What this means:

- **`build_runner` without `--config`** still owns the files of `drr`. It writes them
  again, with the same content, and you lose the time that `drr` saves.
  `--build-filter` does not reliably prevent that.
- **With an older `build_runner`** (seen with 2.4.13), that build also stops with
  "conflicting outputs" when the files exist and `.dart_tool/build` does not. So a
  CI job can pass with a cache and fail without one.
- **`--delete-conflicting-outputs` only hides this:** both tools still write the
  same files. The separate configuration solves it. In the command above, the option
  is only for the files of your other builders. Newer versions ignore it.
- **The first run with `--config=others`** after a normal one deletes the files of
  the builders that are now off. Run `drr` once more after it.

## A builder with a part in the same .g.dart file

Such a builder (a `SharedPartBuilder` of source_gen) does not work together with `drr`, which refuses to write that file.
Use `build_runner` for such a project.
