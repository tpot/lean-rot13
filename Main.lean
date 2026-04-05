import Std

def rot13Char (c : Char) : Char :=
  let n := c.toNat
  if 'a'.toNat ≤ n ∧ n ≤ 'z'.toNat then
    Char.ofNat ('a'.toNat + ((n - 'a'.toNat + 13) % 26))
  else if 'A'.toNat ≤ n ∧ n ≤ 'Z'.toNat then
    Char.ofNat ('A'.toNat + ((n - 'A'.toNat + 13) % 26))
  else
    c

def rot13 (s : String) : String :=
  String.map rot13Char s

def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  let input ← stdin.getLine
  stdout.putStrLn (rot13 input)
