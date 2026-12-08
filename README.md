# Sensor Calibration and Deviation Analyzer

A small 32-bit x86 assembly program that applies a fixed calibration offset to four signed sensor readings, compares each calibrated value with a reference, and reports the signed deviations and their sum.

The project is implemented in MASM and uses the Irvine32 library for console output. It is intended as an assembly-language learning exercise in signed values, sign extension, indexed arrays, loops, and arithmetic.

## What it does

For each raw reading, the program calculates:

```text
corrected reading = raw reading + correction
deviation         = corrected reading - reference value
total deviation   = sum of all deviations
```

The current inputs in `main.asm` are:

| Input | Value |
| --- | --- |
| Raw readings | `-128, -2, 0, 127` |
| Calibration correction | `3` |
| Reference value | `10` |

With these values, the program prints:

```text
Corrected readings: -125 1 3 130
Deviations: -135 -9 -7 120
Total deviation: -31
```

## How it works

`main.asm` runs a four-iteration calibration loop. `MOVSX` sign-extends each signed 8-bit reading and the signed 8-bit correction to 32 bits before addition. The signed 16-bit reference is also sign-extended before subtraction. Corrected readings and deviations are stored as `SDWORD` values, allowing results outside the signed 8-bit range (for example, `130`). The running total is accumulated in `EDI` and saved to `totalDeviation`.

After calculation, the program prints the corrected readings, individual deviations, and total using Irvine32 output procedures. To try different inputs, edit `rawReadings`, `correction`, and `referenceValue` in the `.data` section of `main.asm`.

## Project layout

```text
Sensor-Calibration-and-Deviation-Analyzer/
├── README.md
├── Irvine.zip
├── assets/                                 # Project images
└── Sensor Calibration and Deviation Analyzer/
    ├── Sensor Calibration and Deviation Analyzer.slnx
    └── Sensor Calibration and Deviation Analyzer/
        ├── Sensor Calibration and Deviation Analyzer.vcxproj
        └── main.asm
```

## Requirements

- Windows
- Visual Studio with the **Desktop development with C++** workload and MASM build customization
- The 32-bit Irvine32 library (the project is configured to find its files in `C:\Irvine`)

The repository includes `Irvine.zip`. Extract it and place the Irvine32 include and library files in `C:\Irvine`, or update the include and library paths in the Visual Studio project to match your installation.

## Build and run

1. Open `Sensor Calibration and Deviation Analyzer.slnx` from the `Sensor Calibration and Deviation Analyzer` folder in Visual Studio.
2. Select the **Debug** configuration and **Win32** platform (shown as **x86** in some Visual Studio interfaces). The program uses Irvine32 and is configured for 32-bit execution.
3. Build the solution with **Build > Build Solution** or `Ctrl+Shift+B`.
4. Run without the debugger using `Ctrl+F5` to view the console output.

## Notes

- The Visual Studio project contains x64 configurations, but Irvine32 is a 32-bit library; use Win32/x86 for this program.
- The readings and calibration correction are signed 8-bit values; the reference is a signed 16-bit value. Results are stored as signed 32-bit values.
- This is a fixed-input demonstration: it does not read sensor values from hardware or prompt for input.
