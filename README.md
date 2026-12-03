# Replication file:
# "Macroeconomic effects of collateral requirements and financial shocks" Macroeconomic Dynamics (2026), 1–42 doi:10.1017/S1365100526101552

- MATLAB version R2024a
- Dynare: dynare version 4.4.3
- Python version 3.13

#---------------------------

colcapitalinvest4wo.mod # main file, model solutions, IRFs, main  results

- Run colcapitalinvest4wo.mod file
- Run reportresults

Outputs:

Main results: 

- sensitivity_compare_main_irfs_e10.pdf
- sensitivity_adjcost_main_irfs_e10.pdf
- sensitivity_bankruptcy_main_irfs_e10.pdf

Tables:

- Table 1. Variance decomposition (variance_decomposition_tables.tex)
- Table B2: Prior and posterior distribution of estimated parameters
- Table B3: Data and model moments

#---------------------------

Figure1P.py # produce Figure 1

- Run Figure1P.py

Outputs:   
- Fig1Panela.pdf
- Fig1Panelb.pdf

#---------------------------

VAR: 

- Run VAR_main.m # produce the BVAR model results

Outputs:
- VAR_ROBUSTNESS_EXTENDED_4_Comp_CholFirst.pdf}
- VAR_ROBUSTNESS_EXTENDED_6_Comp_Lag20.pdf}
- VAR_ROBUSTNESS_EXTENDED_2_Comp_SignFixed.pdf}



