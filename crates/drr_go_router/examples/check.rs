fn main() -> std::process::ExitCode {
    // They write to the same files.
    drr_testing::check(&[drr_go_router::load, drr_json::load, drr_riverpod::load])
}
