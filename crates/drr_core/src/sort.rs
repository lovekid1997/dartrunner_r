//! `List.sort` of Dart. Ported from `sdk/lib/internal/sort.dart`: the result
//! depends on the algorithm when the order is not consistent, and for elements
//! that are equal.

/// Below this length, an insertion sort.
const THRESHOLD: isize = 32;

/// Sorts [list]. [compare] is negative, zero or positive, as in Dart.
pub fn sort<T: Clone>(list: &mut [T], compare: &dyn Fn(&T, &T) -> i32) {
    range(list, 0, list.len() as isize - 1, compare);
}

/// From [left] to [right], both included.
fn range<T: Clone>(a: &mut [T], left: isize, right: isize, compare: &dyn Fn(&T, &T) -> i32) {
    if right - left <= THRESHOLD {
        for i in left + 1..=right {
            let mut j = i as usize;
            while j as isize > left && compare(&a[j - 1], &a[j]) > 0 {
                a.swap(j - 1, j);
                j -= 1;
            }
        }
    } else {
        quicksort(a, left as usize, right as usize, compare);
    }
}

fn quicksort<T: Clone>(a: &mut [T], left: usize, right: usize, compare: &dyn Fn(&T, &T) -> i32) {
    // The two pivots are the second and the fourth of five elements.
    let sixth = (right - left + 1) / 6;
    let index1 = left + sixth;
    let index5 = right - sixth;
    let index3 = (left + right) / 2;
    let index2 = index3 - sixth;
    let index4 = index3 + sixth;
    let mut e = [index1, index2, index3, index4, index5].map(|i| a[i].clone());
    for (x, y) in [
        (0, 1),
        (3, 4),
        (0, 2),
        (1, 2),
        (0, 3),
        (2, 3),
        (1, 4),
        (1, 2),
        (3, 4),
    ] {
        if compare(&e[x], &e[y]) > 0 {
            e.swap(x, y);
        }
    }
    let [e1, pivot1, e3, pivot2, e5] = e;
    a[index1] = e1;
    a[index3] = e3;
    a[index5] = e5;
    a[index2] = a[left].clone();
    a[index4] = a[right].clone();

    let mut less = left + 1;
    let mut great = right - 1;
    let pivots_are_equal = compare(&pivot1, &pivot2) == 0;
    if pivots_are_equal {
        let mut k = less;
        while k <= great {
            let order = compare(&a[k], &pivot1);
            if order < 0 {
                a.swap(k, less);
                less += 1;
            } else if order > 0 {
                loop {
                    let order = compare(&a[great], &pivot1);
                    if order > 0 {
                        great -= 1;
                        continue;
                    }
                    exchange(a, k, &mut less, &mut great, order < 0);
                    break;
                }
            }
            k += 1;
        }
    } else {
        partition(
            a,
            &mut less,
            &mut great,
            &|x| compare(x, &pivot1) < 0,
            &|x| compare(x, &pivot2) > 0,
            &|x| compare(x, &pivot1) < 0,
        );
    }

    a[left] = a[less - 1].clone();
    a[less - 1] = pivot1.clone();
    a[right] = a[great + 1].clone();
    a[great + 1] = pivot2.clone();
    range(a, left as isize, less as isize - 2, compare);
    range(a, great as isize + 2, right as isize, compare);
    if pivots_are_equal {
        return;
    }
    // A large middle part: takes out what equals a pivot.
    if less < index1 && great > index5 {
        while compare(&a[less], &pivot1) == 0 {
            less += 1;
        }
        while compare(&a[great], &pivot2) == 0 {
            great -= 1;
        }
        partition(
            a,
            &mut less,
            &mut great,
            &|x| compare(x, &pivot1) == 0,
            &|x| compare(x, &pivot2) == 0,
            &|x| compare(x, &pivot1) < 0,
        );
    }
    range(a, less as isize, great as isize, compare);
}

/// Moves the elements that are [low] to the front and those that are [high] to
/// the end. [is_low]: the same for an element from the end; Dart asks another
/// question there.
fn partition<T: Clone>(
    a: &mut [T],
    less: &mut usize,
    great: &mut usize,
    low: &dyn Fn(&T) -> bool,
    high: &dyn Fn(&T) -> bool,
    is_low: &dyn Fn(&T) -> bool,
) {
    let mut k = *less;
    while k <= *great {
        if low(&a[k]) {
            a.swap(k, *less);
            *less += 1;
        } else if high(&a[k]) {
            loop {
                if high(&a[*great]) {
                    *great -= 1;
                    if *great < k {
                        break;
                    }
                    continue;
                }
                let is_low = is_low(&a[*great]);
                exchange(a, k, less, great, is_low);
                break;
            }
        }
        k += 1;
    }
}

/// Moves the element [k] to the end, and the one from there to [k], or to the
/// front when [is_low].
fn exchange<T: Clone>(a: &mut [T], k: usize, less: &mut usize, great: &mut usize, is_low: bool) {
    let element = a[k].clone();
    if is_low {
        a[k] = a[*less].clone();
        a[*less] = a[*great].clone();
        *less += 1;
    } else {
        a[k] = a[*great].clone();
    }
    a[*great] = element;
    *great -= 1;
}

#[cfg(test)]
mod tests {
    use super::*;

    type Compare<'f> = &'f dyn Fn(&i32, &i32) -> i32;

    /// Hashes of the lists that Dart 3.5 sorted with the same functions. The
    /// first one is not transitive.
    const EXPECTED: &[(i32, [i64; 4])] = &[
        (2, [34224, 7614, 7614, 7614]),
        (10, [251859, 316476, 316476, 930509]),
        (32, [330378, 780460, 368375, 797877]),
        (33, [242302, 540499, 98714, 844605]),
        (34, [94025, 629729, 456656, 544353]),
        (47, [249126, 830189, 418313, 750450]),
        (64, [325377, 763136, 389049, 918395]),
        (100, [122978, 765086, 73672, 623059]),
        (173, [804533, 283627, 656260, 476629]),
        (400, [590817, 662102, 175539, 611696]),
        (1000, [573076, 667630, 211116, 540242]),
    ];

    #[test]
    fn sorts_like_dart() {
        let order = |a: i32, b: i32| a.cmp(&b) as i32;
        let functions: [Compare; 4] = [
            &|a, b| [0, 1, -1][(a - b).rem_euclid(3) as usize],
            &|a, b| order(a / 10, b / 10),
            &|a, b| order(*a, *b),
            &|a, b| order(a % 2, b % 2),
        ];
        for (length, expected) in EXPECTED {
            for (compare, hash) in functions.iter().zip(expected) {
                let mut list: Vec<i32> = (0..*length)
                    .map(|i| (i * 7919 + i * i * 31) % 1009)
                    .collect();
                sort(&mut list, compare);
                let actual = list
                    .iter()
                    .fold(7, |h, &x| (h * 31 + i64::from(x)) % 1_000_003);
                assert_eq!(actual, *hash, "{length}");
            }
        }
    }
}
