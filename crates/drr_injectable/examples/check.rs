fn main() -> std::process::ExitCode {
    drr_testing::check(&[drr_injectable::load, drr_riverpod::load])
}
