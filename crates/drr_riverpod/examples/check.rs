fn main() -> std::process::ExitCode {
    drr_testing::check(&[drr_json::load, drr_riverpod::load])
}
