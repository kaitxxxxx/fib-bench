#![forbid(unsafe_code)]

use std::env;

// naive recursive Fibonacci
fn fib(n: u64) -> u64 {
    match n {
        0 => 0,
        1 => 1,
        _ => fib(n - 1) + fib(n - 2),
    }
}

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        eprintln!("Usage: {} <number>", args[0]);
        std::process::exit(1);
    }
    
    let n: u64 = args[1].parse().expect("Invalid number");
    println!("{}", fib(n));
}