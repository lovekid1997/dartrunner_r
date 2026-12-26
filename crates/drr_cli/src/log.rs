//! What `drr` prints: the steps of a long run, the files that changed, and
//! every problem at the end.

use std::collections::BTreeMap;
use std::fmt::Write as _;
use std::io::{IsTerminal, Write};
use std::sync::{Arc, Mutex, Weak};
use std::time::{Duration, Instant};

use drr_core::run::Progress;

/// How many files a list has without `--verbose`.
const LIST: usize = 10;
/// In a terminal, a run with fewer libraries to analyze only shows its result.
const LONG_RUN: usize = 20;

#[derive(Clone, Copy, PartialEq)]
pub enum Level {
    /// Only problems.
    Quiet,
    Normal,
    /// All files, and the slowest libraries.
    Verbose,
}

/// What happened to an output, or for `check`: would happen.
#[derive(Clone, Copy, PartialEq)]
pub enum Change {
    New,
    Changed,
    Same,
    /// The library has nothing to generate any more.
    Removed,
}

/// The result of a run, in the order of the outputs.
#[derive(Default)]
pub struct Summary {
    pub files: Vec<(String, Change)>,
    /// How many files have code of each generator.
    pub generators: Vec<(&'static str, usize)>,
    /// Outputs and why they failed.
    pub failed: Vec<(String, String)>,
}

/// ANSI colors, when the stream is a terminal.
#[derive(Clone, Copy)]
struct Style(bool);

impl Style {
    fn of(is_terminal: bool) -> Style {
        #[cfg(windows)]
        let is_terminal =
            is_terminal && anstyle_query::windows::enable_ansi_colors() != Some(false);
        Style(is_terminal && std::env::var_os("NO_COLOR").is_none_or(|v| v.is_empty()))
    }

    fn paint(self, code: &str, text: &str) -> String {
        if self.0 {
            format!("\x1b[{code}m{text}\x1b[0m")
        } else {
            text.to_owned()
        }
    }
    fn dim(self, text: &str) -> String {
        self.paint("2", text)
    }
    fn bold(self, text: &str) -> String {
        self.paint("1", text)
    }
    fn green(self, text: &str) -> String {
        self.paint("32", text)
    }
    fn yellow(self, text: &str) -> String {
        self.paint("33", text)
    }
    fn red(self, text: &str) -> String {
        self.paint("31", text)
    }
}

#[derive(Default)]
struct State {
    /// Lines that are only printed when the run turns out to be long.
    held: Vec<String>,
    has_read: bool,
    is_long: bool,
    /// The present step: its name, what it works on, and its start.
    step: Option<(&'static str, String, Instant)>,
    /// The first libraries are done, and the next ones need their code.
    is_second: bool,
    /// Libraries that are done, of all.
    done: Option<(usize, usize)>,
    frame: usize,
    times: Vec<(Duration, String)>,
    warnings: Vec<String>,
}

pub struct Log {
    level: Level,
    check: bool,
    start: Instant,
    /// The present step is shown and drawn again until it is done.
    is_live: bool,
    out: Style,
    err: Style,
    state: Arc<Mutex<State>>,
}

impl Log {
    /// [title] is printed first, in a long run.
    pub fn new(level: Level, check: bool, title: &[String]) -> Log {
        let is_terminal = std::io::stdout().is_terminal();
        let out = Style::of(is_terminal);
        let mut held: Vec<String> = title.to_vec();
        if let Some(first) = held.first_mut() {
            *first = out.bold(first);
        }
        for line in held.iter_mut().skip(1) {
            *line = out.dim(line);
        }
        held.push(String::new());
        let log = Log {
            level,
            check,
            start: Instant::now(),
            is_live: is_terminal
                && level != Level::Quiet
                && std::env::var_os("TERM").is_none_or(|t| t != "dumb"),
            out,
            err: Style::of(std::io::stderr().is_terminal()),
            state: Arc::new(Mutex::new(State {
                held,
                ..State::default()
            })),
        };
        if log.is_live {
            let state = Arc::downgrade(&log.state);
            std::thread::spawn(move || redraw(&state, out));
        }
        log
    }

    pub fn progress(&self, progress: &Progress<'_>) {
        let state = &mut *self.state.lock().unwrap();
        let begin = |state: &mut State, name, what| {
            state.step = Some((name, what, Instant::now()));
        };
        match *progress {
            Progress::Reading if !state.has_read => begin(state, "Reading", "files".to_owned()),
            Progress::Read { files } if !state.has_read => {
                state.has_read = true;
                self.end_step(state, "Read", &counted(files, "file", "files"));
            }
            Progress::Reading | Progress::Read { .. } => {}
            Progress::Analyzing { libraries } => {
                state.is_long |= !self.is_live || libraries >= LONG_RUN;
                begin(state, "Analyzing", libraries_text(libraries));
            }
            Progress::Generating { libraries } => {
                self.end_step(state, "Analyzed", &libraries_text(libraries));
                begin(state, "Generating", String::new());
                state.done = Some((0, libraries));
            }
            Progress::Library { file, time } => {
                if let Some((done, _)) = &mut state.done {
                    *done += 1;
                }
                if self.level == Level::Verbose {
                    state.times.push((time, file.to_owned()));
                }
            }
            Progress::Generated { libraries } => {
                state.done = None;
                self.end_step(state, "Generated", &libraries_text(libraries));
                state.is_second = true;
            }
            Progress::Warning(text) => state.warnings.push(text.to_owned()),
        }
    }

    fn end_step(&self, state: &mut State, name: &str, what: &str) {
        let Some((_, _, start)) = state.step.take() else {
            return;
        };
        self.clear_line();
        let mut time = seconds(start.elapsed());
        if state.is_second {
            time += "  with generated code";
        }
        state.held.push(format!(
            "  {} {name:<10} {what:<16} {}",
            self.out.green("✓"),
            self.out.dim(&time)
        ));
        let is_shown = self.level == Level::Verbose || state.is_long;
        if is_shown && self.level != Level::Quiet {
            for line in state.held.drain(..) {
                put(std::io::stdout(), &format!("{line}\n"));
            }
        }
    }

    fn clear_line(&self) {
        if self.is_live {
            put(std::io::stdout(), "\r\x1b[2K");
        }
    }

    /// Prints the result. The text of each problem is without [root].
    pub fn finish(self, summary: &Summary, root: &str) {
        let state = std::mem::take(&mut *self.state.lock().unwrap());
        self.clear_line();
        let is_long = state.is_long && state.held.is_empty();
        if self.level != Level::Quiet {
            let list = self.list(&summary.files);
            let slowest = if self.level == Level::Verbose {
                self.slowest(state.times)
            } else {
                String::new()
            };
            if is_long || !list.is_empty() {
                put(std::io::stdout(), "\n");
            }
            for block in [list, slowest].iter().filter(|b| !b.is_empty()) {
                put(std::io::stdout(), &format!("{block}\n"));
            }
        }
        if self.level == Level::Quiet && self.check {
            put(std::io::stderr(), &self.list(&summary.files));
        }
        put(
            std::io::stderr(),
            &self.problems(&state.warnings, &summary.failed, root),
        );
        if self.level != Level::Quiet {
            put(std::io::stdout(), &self.result(summary));
        }
    }

    fn list(&self, files: &[(String, Change)]) -> String {
        let mut out = String::new();
        let is_other = |f: &&(String, Change)| f.1 != Change::Same;
        let count = files.iter().filter(is_other).count();
        let is_all_new = files.iter().all(|f| f.1 == Change::New);
        let is_verbose = self.level == Level::Verbose;
        // The first run: the number says it all.
        if !is_verbose && !self.check && is_all_new && count > LIST {
            return out;
        }
        // For a check, these are the problems.
        let is_all = is_verbose || self.check && self.level == Level::Quiet;
        let shown = if is_all { count } else { LIST };
        for (file, change) in files.iter().filter(is_other).take(shown) {
            let mark = match change {
                Change::New => self.out.green("+"),
                Change::Removed => self.out.red("-"),
                _ => self.out.yellow("~"),
            };
            let _ = writeln!(out, "  {mark} {file}");
        }
        if count > shown {
            let more = format!("… {} more, see --verbose", number(count - shown));
            let _ = writeln!(out, "  {}", self.out.dim(&more));
        }
        out
    }

    fn slowest(&self, all: Vec<(Duration, String)>) -> String {
        let mut out = String::new();
        let mut of_file: BTreeMap<String, Duration> = BTreeMap::new();
        for (time, file) in all {
            *of_file.entry(file).or_default() += time;
        }
        let mut times: Vec<(Duration, String)> = of_file
            .into_iter()
            .map(|(file, time)| (time, file))
            .collect();
        times.sort_by(|a, b| b.0.cmp(&a.0).then_with(|| a.1.cmp(&b.1)));
        for (i, (time, file)) in times.iter().take(5).enumerate() {
            if i == 0 {
                let _ = writeln!(out, "  {}", self.out.dim("Slowest to generate:"));
            }
            let time = format!("{:.1} ms", time.as_secs_f64() * 1000.0);
            let _ = writeln!(out, "  {} {file}", self.out.dim(&format!("{time:>9}")));
        }
        out
    }

    /// Outputs with the same problem are together.
    fn problems(&self, warnings: &[String], failed: &[(String, String)], root: &str) -> String {
        let mut out = String::new();
        for warning in warnings {
            let _ = writeln!(out, "{} {warning}", self.err.yellow("!"));
        }
        if !warnings.is_empty() {
            out.push('\n');
        }
        let mut groups: Vec<(&str, Vec<&str>)> = Vec::new();
        for (output, problem) in failed {
            match groups.iter_mut().find(|g| g.0 == problem) {
                Some(group) => group.1.push(output),
                None => groups.push((problem, vec![output])),
            }
        }
        for (problem, outputs) in groups {
            for output in outputs {
                let _ = writeln!(out, "{} {}", self.err.red("✗"), self.err.bold(output));
            }
            for line in problem.replace(&format!("{root}/"), "").lines() {
                let _ = writeln!(out, "  {line}");
            }
            out.push('\n');
        }
        out
    }

    fn result(&self, summary: &Summary) -> String {
        let count = |change| summary.files.iter().filter(|f| f.1 == change).count();
        let (new, changed, same, removed) = (
            count(Change::New),
            count(Change::Changed),
            count(Change::Same),
            count(Change::Removed),
        );
        let failed = summary.failed.len();
        let time = seconds(self.start.elapsed());
        let is_ok = failed == 0 && !(self.check && new + changed + removed > 0);
        let mark = if is_ok {
            self.out.green("✓")
        } else {
            self.out.red("✗")
        };
        let mut generators = String::new();
        let text = if new + changed + removed + failed == 0 {
            if same == 0 {
                "Nothing to generate".to_owned()
            } else {
                format!("Up to date · {}", counted(same, "file", "files"))
            }
        } else if changed + same + removed + failed == 0 && !self.check {
            if summary.generators.len() > 1 {
                let count = |(name, n): &(&str, usize)| format!("{name} {}", number(*n));
                let all: Vec<String> = summary.generators.iter().map(count).collect();
                generators = format!("  {}\n", self.out.dim(&all.join(" · ")));
            }
            format!("{} written", counted(new, "file", "files"))
        } else {
            let names = if self.check {
                ["failed", "differ", "missing", "not needed", "up to date"]
            } else {
                ["failed", "changed", "new", "removed", "unchanged"]
            };
            let counts = [failed, changed, new, removed, same].into_iter().zip(names);
            let parts = counts.filter(|c| c.0 > 0);
            let parts: Vec<String> = parts.map(|(n, s)| format!("{} {s}", number(n))).collect();
            parts.join(", ")
        };
        format!(
            "{mark} {} {}\n{generators}",
            self.out.bold(&text),
            self.out.dim(&format!("in {time}"))
        )
    }
}

impl Drop for Log {
    /// A run that stops early leaves no half line.
    fn drop(&mut self) {
        if let Ok(mut state) = self.state.lock()
            && state.step.take().is_some()
        {
            self.clear_line();
        }
    }
}

/// A reader that is gone, as in `drr build | head`, must not stop the run.
fn put(mut stream: impl Write, text: &str) {
    let _ = stream.write_all(text.as_bytes());
    let _ = stream.flush();
}

/// A problem that stopped the run.
pub fn fatal(problem: &str) {
    let style = Style::of(std::io::stderr().is_terminal());
    put(
        std::io::stderr(),
        &format!("{} {problem}\n", style.red("✗")),
    );
}

/// Draws the present step until the log is gone.
fn redraw(state: &Weak<Mutex<State>>, style: Style) {
    const FRAMES: [&str; 10] = ["⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏"];
    loop {
        std::thread::sleep(Duration::from_millis(80));
        let Some(state) = state.upgrade() else {
            return;
        };
        let mut state = state.lock().unwrap();
        state.frame += 1;
        let Some((name, what, start)) = &state.step else {
            continue;
        };
        let what = match state.done {
            Some((done, all)) => format!("{} of {}", number(done), libraries_text(all)),
            None => what.clone(),
        };
        // The lock is held, so that nothing else prints in between.
        let line = format!(
            "\r\x1b[2K  {} {name:<10} {what} {}",
            style.yellow(FRAMES[state.frame % FRAMES.len()]),
            style.dim(&seconds(start.elapsed()))
        );
        put(std::io::stdout(), &line);
    }
}

fn libraries_text(count: usize) -> String {
    counted(count, "library", "libraries")
}

fn counted(count: usize, one: &str, many: &str) -> String {
    format!("{} {}", number(count), if count == 1 { one } else { many })
}

/// With a comma between thousands.
fn number(value: usize) -> String {
    let digits = value.to_string();
    let mut out = String::new();
    for (i, digit) in digits.chars().enumerate() {
        if i > 0 && (digits.len() - i).is_multiple_of(3) {
            out.push(',');
        }
        out.push(digit);
    }
    out
}

fn seconds(time: Duration) -> String {
    if time < Duration::from_secs(1) {
        format!("{} ms", time.as_millis())
    } else {
        format!("{:.1} s", time.as_secs_f64())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn log(level: Level, check: bool, color: bool) -> Log {
        Log {
            level,
            check,
            start: Instant::now(),
            is_live: false,
            out: Style(color),
            err: Style(color),
            state: Arc::default(),
        }
    }

    fn files(new: usize, changed: usize, same: usize) -> Vec<(String, Change)> {
        let of = |n, change| (0..n).map(move |i| (format!("lib/{i}.g.dart"), change));
        of(new, Change::New)
            .chain(of(changed, Change::Changed))
            .chain(of(same, Change::Same))
            .collect()
    }

    /// The result without its time.
    fn result(check: bool, [new, changed, same, failed]: [usize; 4]) -> String {
        let summary = Summary {
            files: files(new, changed, same),
            generators: vec![("freezed", 1200), ("retrofit", 1)],
            failed: vec![(String::new(), String::new()); failed],
        };
        let text = log(Level::Normal, check, false).result(&summary);
        let (start, end) = text.split_once(" in ").unwrap();
        format!("{start}{}", &end[end.find('\n').unwrap()..])
    }

    #[test]
    fn results() {
        assert_eq!(result(false, [0, 0, 0, 0]), "✓ Nothing to generate\n");
        assert_eq!(result(false, [0, 0, 1, 0]), "✓ Up to date · 1 file\n");
        assert_eq!(
            result(false, [1201, 0, 0, 0]),
            "✓ 1,201 files written\n  freezed 1,200 · retrofit 1\n"
        );
        assert_eq!(
            result(false, [1, 2, 3, 0]),
            "✓ 2 changed, 1 new, 3 unchanged\n"
        );
        assert_eq!(result(false, [0, 0, 3, 1]), "✗ 1 failed, 3 unchanged\n");
        assert_eq!(result(true, [0, 0, 3, 0]), "✓ Up to date · 3 files\n");
        assert_eq!(
            result(true, [1, 2, 3, 0]),
            "✗ 2 differ, 1 missing, 3 up to date\n"
        );
        assert_eq!(result(true, [1, 0, 0, 0]), "✗ 1 missing\n");
        let summary = Summary {
            files: vec![(String::new(), Change::Removed)],
            ..Summary::default()
        };
        let text = |check| log(Level::Normal, check, false).result(&summary);
        assert!(text(false).starts_with("✓ 1 removed in "));
        assert!(text(true).starts_with("✗ 1 not needed in "));
    }

    #[test]
    fn lists() {
        let normal = log(Level::Normal, false, false);
        assert_eq!(
            normal.list(&files(1, 1, 5)),
            "  + lib/0.g.dart\n  ~ lib/0.g.dart\n"
        );
        assert_eq!(normal.list(&files(0, 0, 5)), "");
        // The first run: the number says it all.
        assert_eq!(normal.list(&files(30, 0, 0)), "");
        let long = normal.list(&files(0, 30, 1));
        assert_eq!(long.lines().count(), 11);
        assert!(long.ends_with("  … 20 more, see --verbose\n"), "{long}");
        let verbose = log(Level::Verbose, false, false);
        assert_eq!(verbose.list(&files(30, 0, 1)).lines().count(), 30);
    }

    #[test]
    fn problems() {
        let failed = [
            ("a.freezed.dart", "/p/lib/a.dart is bad"),
            ("b.g.dart", "x\ny"),
        ];
        let failed = failed.map(|(a, b)| (a.to_owned(), b.to_owned()));
        let mut failed = failed.to_vec();
        failed.push(("a.g.dart".to_owned(), failed[0].1.clone()));
        let text = log(Level::Quiet, false, false).problems(&["careful".to_owned()], &failed, "/p");
        assert_eq!(
            text,
            "! careful\n\n✗ a.freezed.dart\n✗ a.g.dart\n  lib/a.dart is bad\n\n✗ b.g.dart\n  x\n  y\n\n"
        );
    }

    #[test]
    fn colors() {
        let text = log(Level::Normal, false, true).list(&files(1, 0, 1));
        assert_eq!(text, "  \x1b[32m+\x1b[0m lib/0.g.dart\n");
    }
}
