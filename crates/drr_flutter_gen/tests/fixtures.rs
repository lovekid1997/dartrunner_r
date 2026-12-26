use drr_testing::{differences_of, fixture};

fn compare(name: &str) {
    let problems = differences_of(&fixture(name), ".gen.dart", drr_flutter_gen::generate);
    assert!(problems.is_empty(), "{}", problems.join("\n"));
}

#[test]
fn flutter_gen_dot() {
    compare("flutter_gen_dot");
}

#[test]
fn flutter_gen_snake() {
    compare("flutter_gen_snake");
}

/// The original sorts these in another order on Windows. CI compares that when
/// it is started by hand.
#[test]
#[cfg(not(windows))]
fn flutter_gen_order() {
    compare("flutter_gen_order");
}

#[test]
fn flutter_gen_camel() {
    compare("flutter_gen_camel");
}
