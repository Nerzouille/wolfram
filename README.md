# Wolfram

A Haskell implementation of Wolfram's Elementary Cellular Automaton.

## Description

This project implements Stephen Wolfram's elementary cellular automata in Haskell. It allows you to simulate any of the 256 elementary rules on an infinite grid (conceptually), visualizing the evolution of the cells over time.

Features:
-   **Complete Rule Set**: Supports all 256 elementary rules (0-255).
-   **Flexible View**: Configure the window size, starting generation, and number of lines to display.
-   **Window Management**: Shift the viewing window left or right to explore the infinite grid.
-   **Optimized in Haskell**: Built using functional programming paradigms for clean and efficient rule processing.

## Prerequisites

-   **Stack**: The Haskell Tool Stack.
    -   Installation guide: [https://docs.haskellstack.org/en/stable/install_and_upgrade/](https://docs.haskellstack.org/en/stable/install_and_upgrade/)

## Installation & Building

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/githubuser/wolfram.git
    cd wolfram
    ```

2.  **Build the project**:
    You can use the provided `Makefile` or `stack` directly.

    Using Make:
    ```bash
    make
    ```

    Using Stack:
    ```bash
    stack build --copy-bins
    ```

3.  **Clean up** (optional):
    ```bash
    make clean
    ```

## Usage

The executable is named `wolfram`. You can run it with various command-line arguments to control the simulation.

### Syntax

```bash
./wolfram --rule <number> [options]
```

### Options

| Flag | Description | Type | Default |
| :--- | :--- | :--- | :--- |
| `--rule` | **Required.** The rule number to use (0-255). | Integer | None |
| `--start` | The generation (line number) to start displaying from. | Integer | 0 |
| `--lines` | The number of lines (generations) to display. If omitted, runs indefinitely. | Integer | Infinite |
| `--window` | The width of the sliding window to display. | Integer | 80 |
| `--move` | The shift of the window center. Positive moves right, negative moves left. | Integer | 0 |
| `--graphic` | **Bonus**. Enable graphical mode (opens a window). | Boolean | False |

### Bonus: Graphical Mode

You can run the visualization in a graphical window using the `--graphic` flag.
```bash
./wolfram --rule 30 --lines 100 --graphic
```

### Examples

**1. Rule 30 (Chaos & Randomness):**
One of the most famous rules, known for its chaotic and complex behavior.
```bash
./wolfram --rule 30 --lines 20
```

**2. Rule 90 (Sierpinski Triangle):**
Generates a fractal structure resembling the Sierpinski triangle.
```bash
./wolfram --rule 90 --lines 20 --window 100
```

**3. Rule 110 (Turing Complete):**
A rule proven to be Turing complete.
```bash
./wolfram --rule 110 --lines 40
```

**4. Inspecting a future generation with a shifted window:**
View generation 1000, displaying 50 lines, with a window size of 120, shifted 10 units to the right.
```bash
./wolfram --rule 30 --start 1000 --lines 50 --window 120 --move 10
```

## Testing

To run the project's test suite:

```bash
make tests_run
```
or
```bash
stack test
```

## Project Structure

-   `app/`: Contains the main executable entry point (`Main.hs`).
-   `src/`: Contains the library source code (`Opts.hs` logic for argument parsing and CA generation).
-   `test/`: Contains the test suite.
-   `package.yaml`: Project configuration and dependencies.
-   `Makefile`: Build automation scripts.
