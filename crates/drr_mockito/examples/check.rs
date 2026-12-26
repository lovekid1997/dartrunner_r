fn main() -> std::process::ExitCode {
    drr_testing::check(&[drr_freezed::load, drr_json::load, drr_mockito::load])
}
