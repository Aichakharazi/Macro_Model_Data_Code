# Replication file:
# "Macroeconomic effects of collateral requirements and financial shocks" Macroeconomic Dynamics (2026), 1–42 

- MATLAB version R2024a
- Dynare: dynare version 4.4.3
- Python version 3.13

# ---------------------------

colcapitalinvest4wo.mod # main file, model solutions, IRFs, main  results

- Run colcapitalinvest4wo.mod 
- Run reportresults.m

Outputs:

Main results: 

- Figure 2 (sensitivity_compare_main_irfs_e10.pdf)
- Figure 3 (sensitivity_adjcost_main_irfs_e10.pdf)
- Figure 4 (sensitivity_bankruptcy_main_irfs_e10.pdf)

Tables:

- Table 1. Variance decomposition (variance_decomposition_tables.tex)
- Table B2: Prior and posterior distribution of estimated parameters
- Table B3: Data and model moments

# ---------------------------

Figure1P.py # produce Figure 1

- Run Figure1P.py

Outputs:   

- Fig1Panela.pdf
- Fig1Panelb.pdf

# ---------------------------

BVAR: 

- Run PaperCode.m # produce the BVAR model results

Outputs:
- Figure 5 (VAR_ROBUSTNESS_EXTENDED_4_Comp_CholFirst.pdf)
- Figure 6 (VAR_ROBUSTNESS_EXTENDED_6_Comp_Lag20.pdf)
- Figure 7 (VAR_ROBUSTNESS_EXTENDED_2_Comp_SignFixed.pdf)



