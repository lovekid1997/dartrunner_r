fn main() -> std::process::ExitCode {
    // Fixtures also have parts of json_serializable in the same file.
    drr_testing::check(&[drr_hive::load, drr_json::load])
}
