// naive recursive Fibonacci
function fib(n) {
  switch (n) {
    case 0:
      return 0;
    case 1:
      return 1;
    default:
      return fib(n - 1) + fib(n - 2);
  }
}

function main() {
  const args = process.argv.slice(2);
  if (args.length < 1) {
    console.error(`Usage: ${process.argv[1]} <number>`);
    process.exit(1);
  }

  const n = parseInt(args[0], 10);
  if (isNaN(n)) {
    console.error("Invalid number");
    process.exit(1);
  }

  console.log(fib(n));
}

main();
