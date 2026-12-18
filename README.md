# SWYNEX VLSI Design Internship — Task 2: Write Verilog

## Project
A small synthesizable digital controller using the Task 1 logic specification and Task 2 practice data. All records are fictional/synthetic.

## Logic and continuity from Task 1
The public Task 1 repository specifies a rising-edge-triggered registered output with synchronous active-high reset:
- If `reset=1`, `output_y` is cleared to 0 at the rising clock edge.
- Otherwise, `output_y` captures `enable & input_a & input_b`.

Boolean data condition: `Y_next = enable AND input_a AND input_b` when reset is low.
The supplied 16-row dataset agrees: output is 1 only for reset=0, enable=1, input_a=1, input_b=1.

## Files
- `digital_controller.v` — synthesizable RTL.
- `digital_controller_tb.v` — testbench for all 16 supplied vectors.
- `original_practice_data.csv` — unchanged supplied input.
- `data_dictionary.csv` — supplied field definitions.
- `working_output_all_16_cases.csv` — input plus calculated observed output and comparison.
- `validation_template_original.csv` — unchanged supplied validation template.
- `validation_results.csv` — three required validation examples.
- `README.md` — setup, assumptions, limitations and reproduction.

## Field definitions
`case_id` is a text identifier. `reset`, `enable`, `input_a`, `input_b`, and `expected_output` are fictional binary practice values. Keep `case_id` as text.

## Assumptions and constraints
1. `reset` is active-high and synchronous.
2. `output_y` is a registered output updated on the rising edge of `clk`.
3. Inputs `reset`, `enable`, `input_a`, and `input_b` must each be exactly 0 or 1.
4. Missing values and values outside {0,1} are rejected before the RTL input stage; they are not silently changed to zero.
5. The dataset does not specify a clock frequency, so no frequency is assumed.
6. The dataset does not define reset pulse duration or timing; the testbench applies stable values around rising edges.

## Validation
- All 16 supplied rows are evaluated in `working_output_all_16_cases.csv`.
- `validation_results.csv` covers a normal valid case, a missing-input case, and an out-of-domain value (`2`). The last two are pre-RTL input-validation checks because a 1-bit Verilog port cannot represent a missing value or integer 2.
- The supplied CSV/reference-model comparisons are not a substitute for a simulator transcript. Run the Verilog testbench and save the console output as simulator evidence before final submission.

## Run in EDA Playground
1. Open https://www.edaplayground.com/.
2. Select **Verilog** and an available simulator such as **Icarus Verilog**.
3. Paste `digital_controller.v` into the design pane.
4. Paste `digital_controller_tb.v` into the testbench pane.
5. Run the simulation.
6. Confirm the console shows `PASS` for all 16 vectors and `ALL 16 RTL CHECKS PASSED`.
7. Save a readable screenshot of the console as `simulation_evidence.png`.

Alternatively, with Icarus Verilog installed locally:
```bash
iverilog -g2012 -o sim digital_controller.v digital_controller_tb.v
vvp sim
```

## Limitations
- This is a simulated educational controller, not a real client design.
- The RTL assumes validated 1-bit inputs. Missing/out-of-range checks are performed in the data-validation workflow, not synthesized into this module.
- No physical hardware, timing closure, FPGA implementation, or clock-frequency target is specified.
