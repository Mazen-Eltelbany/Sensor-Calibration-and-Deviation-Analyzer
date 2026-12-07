# Sensor Calibration and Deviation Analyzer

## Application Overview

A simulated monitoring device stores four temperature readings as signed 8-bit integers. This program applies a fixed calibration correction to each reading, calculates each corrected reading's deviation from a reference temperature, and computes the total signed deviation. The corrected readings, deviations and total are stored in named memory variables and then displayed on the console as signed decimal integers.
## Implementation Summary
The program follows the standard four-stage structure: initialize, calculate, store, display. The inputs are `rawReadings` (SBYTE array), `correction` (SBYTE) and `referenceValue` (SWORD). The results are stored in `correctedReadings` and `deviations` (SDWORD arrays) and `totalDeviation` (SDWORD), because corrected values can exceed the 8-bit range.
A single fixed-count `LOOP` runs four times. In each iteration, `MOVSX` sign-extends the raw reading to 32 bits in `EAX`, the sign-extended correction is added, and the result is stored in `correctedReadings[esi*4]`. The sign-extended reference value is then subtracted and the deviation is stored in `deviations[esi*4]`. `ESI` is the element index, `ECX` the loop counter, and `EDI` the running total of deviations, which is moved into `totalDeviation` after the loop. The `resultsReady` label marks the debugger breakpoint before the output stage. Inputs are never modified.

#### Build and Execution Instructions

### Requirements

- Windows with Microsoft Visual Studio.
- The Irvine32 library.
### Setup

1. Download The Project.
2. **Extract Irvine32**.
3. **Move the Irvine32 files into `C:\Irvine`**.

### Build and run

4. Open `Sensor Calibration and Deviation Analyzer.slnx` in Visual Studio.
5. Select the **Debug | x86** configuration (not x64).
6. Build the project (Ctrl+Shift+B).
7. Run it (Ctrl+F5) to see the console output.
## Testing Summary
- **Public tests passed:** 8/ 8
- **Public tests failed:** 0/ 8