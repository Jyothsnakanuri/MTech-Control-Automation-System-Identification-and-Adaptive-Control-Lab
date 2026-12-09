# MIMO Control System Modelling and Decoupling

## Objective
Study a multiple-input, multiple-output (MIMO) system using state-space and transfer-function representations, and perform decoupler and IMC process-model calculations.

## Files
- `mimo_code.m` — MATLAB script containing the state-space model and analysis.
- `mimo_exp1.slx` — Simulink model for the experiment.
- `decoupler1.slx` — Simulink decoupler model.

## Work included in the MATLAB script
1. Defines the state-space matrices `A`, `B`, `C`, and `D`.
2. Creates a state-space model with named states and inputs.
3. Converts the state-space model into a transfer-function matrix.
4. Displays individual transfer-function elements.
5. Examines eigenvalues and poles.
6. Forms controllability and observability matrices and displays their ranks.
7. Calculates decoupler expressions.
8. Calculates two IMC process-model expressions.

## How to run
1. Open MATLAB.
2. Set the Current Folder to this project folder.
3. Run `mimo_code.m`.
4. Open the `.slx` files in Simulink to inspect the block diagrams.

## Results
Add verified screenshots/plots and actual observations here after running the files. Do not add unverified numerical conclusions.

## Software
MATLAB and Simulink. The script uses Control System Toolbox functions such as `ss`, `tf`, `obsv`, and `ctrb`.
