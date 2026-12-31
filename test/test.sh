#!/bin/bash
assert() {
  expected="$1"
  input="$2"

  ./5cc "$input" > tmp.s
  cc -o tmp tmp.s
  ./tmp
  actual="$?"

  if [ "$actual" = "$expected" ]; then
    echo "$input => $actual"
    rm tmp  tmp.s -f
  else
    echo "$input => $expected expected, but got $actual"
    rm tmp  tmp.s -f
    exit 1
  fi
}

assert 0 0
assert 42 42

assert 21 "5+20-4"

echo OK
