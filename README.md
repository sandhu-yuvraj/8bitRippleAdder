# 8-Bit Ripple Carry Adder

An 8-bit binary adder implemented in Verilog using a 1-bit full adder at each
stage. The carry output of one stage becomes the carry input of the next stage,
forming a ripple carry adder.

## Features

- 8-bit inputs: `a` and `b`
- 1-bit input carry: `cin`
- 8-bit sum output: `sum`
- 1-bit carry output: `cout`
- Gate-level implementation of the full adder
- Generate loop used to instantiate eight full-adder stages
- Verilog testbenches for all full-adder input combinations and representative
  ripple-adder cases

## Implementation

### Full adder

The full adder in `fullAdder.v` computes:

```text
sum  = a XOR b XOR cin
cout = (a AND b) OR ((a XOR b) AND cin)
```

### 8-bit ripple carry adder

The ripple adder in `rippleAdder8.v`:

1. Sets `carry[0]` to `cin`.
2. Instantiates one `full_adder` for each bit position.
3. Connects each carry output to the next stage's carry input.
4. Produces the carry out from `carry[8]`.

The calculated result is:

```text
{cout, sum} = a + b + cin
```

## Project Files

| File | Description |
| --- | --- |
| `fullAdder.v` | 1-bit full-adder module |
| `fullAdder_tb.v` | Testbench for all 8 combinations of `a`, `b`, and `cin` |
| `rippleAdder8.v` | 8-bit ripple carry adder |
| `rippleAdder8_tb.v` | Testbench with boundary and random test cases |
| `Report.pdf` | Project report |
| `fullAdder.png.png` | Full-adder circuit image |
| `rippleAdder8.png.png` | Ripple-adder circuit image |
| `*.vcd` | Waveform dump files |
| `*.vvp` | Compiled Icarus Verilog simulation files |

## Simulation

The project can be simulated with [Icarus Verilog](https://steveicarus.github.io/iverilog/)
and viewed with GTKWave.

### Simulate the full adder

```powershell
iverilog -o fullAdder_tb.vvp fullAdder.v fullAdder_tb.v
vvp fullAdder_tb.vvp
```

### Simulate the 8-bit ripple adder

```powershell
iverilog -o rippleAdder8_tb.vvp fullAdder.v rippleAdder8.v rippleAdder8_tb.v
vvp rippleAdder8_tb.vvp
```

Each simulation writes a `.vcd` waveform file:

```powershell
gtkwave fullAdder.vcd
gtkwave rippleAdder8.vcd
```

## Test Coverage

The full-adder testbench verifies all 8 possible input combinations.

The ripple-adder testbench verifies:

- `0 + 0 + 0`
- `3 + 1`
- Carry propagation from bit 7 to `cout`
- An input carry propagated through all eight stages
- Ten pseudo-random 8-bit additions

It reports a failure with `$fatal` if the calculated `{cout, sum}` value differs
from the expected result.
