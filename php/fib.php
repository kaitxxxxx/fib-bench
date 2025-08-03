<?php

// naive recursive Fibonacci
function fib($n) {
    switch ($n) {
        case 0:
            return 0;
        case 1:
            return 1;
        default:
            return fib($n - 1) + fib($n - 2);
    }
}

function main() {
    global $argv;
    if (count($argv) < 2) {
        fprintf(STDERR, "Usage: %s <number>\n", $argv[0]);
        exit(1);
    }
    
    $n = intval($argv[1]);
    if ($n < 0) {
        fprintf(STDERR, "Invalid number\n");
        exit(1);
    }
    
    echo fib($n) . "\n";
}

main();

?> 