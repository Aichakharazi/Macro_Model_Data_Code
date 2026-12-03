% BVAR model 
% produce Figures 5, 6 and 7: 
% VAR_ROBUSTNESS_EXTENDED_4_Comp_CholFirst.pdf
% VAR_ROBUSTNESS_EXTENDED_6_Comp_Lag20.pdf
% VAR_ROBUSTNESS_EXTENDED_2_Comp_SignFixed.pdf

start_time = clock;
addpath([pwd '/subroutines/']) 
runIdentifier='VAR_ROBUSTNESS_EXTENDED';

%
[tempData,tempText]  = xlsread('outEstimQQDRT.xlsx','Sheet1');
VARdata.data              =tempData(:,2:end);
VARdata.dates             =x2mdate(tempData(:,1));



nDataCols = size(VARdata.data, 2);

if size(tempText,1) >= 2
    descRow  = tempText(1,1:end);
    labelRow = tempText(2,1:end);
elseif size(tempText,1) == 1
    %
    descRow  = tempText(1,1:end);
    labelRow = tempText(1,1:end);
else
    error('outEstimQQDRT.xlsx:Sheet1 does not contain any text header row. Check the file/sheet name.');
end

if numel(labelRow) == nDataCols + 1
    
    % 
    descRow  = descRow(2:end);
    labelRow = labelRow(2:end);
elseif numel(labelRow) ~= nDataCols
    error(['Header row has %d entries but VARdata.data has %d variable ' ...
           'columns. Check that outEstimQQDRT.xlsx:Sheet1 has one text ' ...
           'header row/column per data column (plus optionally a Dates ' ...
           'header).'], numel(labelRow), nDataCols);
end

VARdata.description = descRow;
VARdata.labels       = labelRow;

%-MODEL SPECIFICATION-----------------------------------------------------%
varList                        =VARdata.labels;
beginT                         =datenum(2000,1,1);          
endT                           =datenum(2026,07,1);
beginPreT                      =datenum(1990,1,1); 
endPreT                        =datenum(1999,10,1);
modelSpec.presample            =true;
modelSpec.priorType            ='VAR'; 
modelSpec.nVARlags             =5; 
modelSpec.nHorizons            =20;




% --- SIGN RESTRICTION CONFIGURATION ---
modelSpec.SignRestrictions = { ...
    'netwobs',      1; ...
    'externobs',   1; ...
    'investobs',     1; ...
    'gdpobs',         1  ...
};
modelSpec.SignHorizon = 6; 
shockVar                       ='SUBLPDCISTQNQobs';
shockSize                      =-1;          

%-HYPERPRIORS SETTINGS BASELINE-------------------------------------------%
hyperPars.isrw                   =true(1,numel(varList)); 
hyperPars.lambda                 =.4;    
hyperPars.lambdaC                =1e5;   
hyperPars.lambdaP                =.4;    
hyperPars.miu                    =1;     
hyperPars.theta                  =2;     
hyperPars.alpha                  =2;     
hyperPriorsOptions.Vc            =1e5;                   
hyperPriorsOptions.pos           =find(~hyperPars.isrw); 
hyperPriorsOptions.MNalpha       =[];                    
hyperPriorsOptions.MNpsi         =false;                 
hyperPriorsOptions.noc           =false;                 
hyperPriorsOptions.sur           =false;                 
hyperPriorsOptions.Fcast         =false;                 
hyperPriorsOptions.hz            =modelSpec.nHorizons;   
hyperPriorsOptions.mcmc          =false;                 
hyperPriorsOptions.Ndraws        =1200;                  
hyperPriorsOptions.Ndrawsdiscard =200;                   
hyperPriorsOptions.MCMCconst     =1;                     
hyperPriorsOptions.MCMCfcast     =false;                 
hyperPriorsOptions.MCMCstorecoeff=false;                 
hyperPriorsOptions.priorType     =modelSpec.priorType;
GibbsOptions.iterations          =1200;
GibbsOptions.burnin              =200;
GibbsOptions.jump                =1;
hyperPriorsOptions.GibbsOptions  =GibbsOptions;

% --- FORK 1: HIERARCHICAL SETTINGS (Main Model Optimizer) ---
opts_hier                        = hyperPriorsOptions;
opts_hier.hyperpriors            = true; 
opts_hier.initialValues          = hyperPars;

% --- FORK 2: FIXED PRIORS SETTINGS (Fixed Lambda = 0.2) ---
opts_fixed                       = hyperPriorsOptions;
opts_fixed.hyperpriors           = false; 
fixedPars                        = hyperPars;
fixedPars.lambda                 = 0.2;   
opts_fixed.initialValues         = fixedPars;

%-LOAD DATA IN MODEL STRUCTURE--------------------------------------------%
[~,selectN]                 =ismember(varList,VARdata.labels);
selectT                     =VARdata.dates>=beginT & VARdata.dates<=endT;
selectPreT                  =VARdata.dates>=beginPreT & VARdata.dates<=endPreT;
macroVarData                =VARdata.data(selectT,selectN);
macroVarDates                =VARdata.dates(selectT);
macroVarPreData             =VARdata.data(selectPreT,selectN);
macroVarPreDates            =VARdata.dates(selectPreT);
macroVarNames               =VARdata.description(selectN);
macroVarLabels              =VARdata.labels(selectN);

dataStructure.data          =macroVarData;
dataStructure.dates         =macroVarDates;
dataStructure.preSdata      =macroVarPreData;
dataStructure.preSdates     =macroVarPreDates;
dataStructure.varname       =macroVarLabels;
dataStructure.varLongName   =macroVarNames;

modelSpec.shockSize         =shockSize*double(ismember(dataStructure.varname,shockVar))';
modelSpec.shockVar          =ismember(dataStructure.varname,shockVar);

% =========================================================================%                  

Y_purge = dataStructure.data;
shock_idx = find(modelSpec.shockVar);

% 
p_purge = 2; 
X_clean = [];
for l = 1:p_purge
    % 
    vars_to_clean = ismember(dataStructure.varname, {'gdpobs', 'investobs', dataStructure.varname{shock_idx}});
    X_clean = [X_clean, Y_purge(p_purge+1-l:end-l, vars_to_clean)];
end

Y_target = Y_purge(p_purge+1:end, shock_idx);
X_clean  = [ones(size(X_clean, 1), 1), X_clean];

% 
beta_clean = (X_clean' * X_clean) \ (X_clean' * Y_target);
purged_shock_series = Y_target - X_clean * beta_clean;

% 
dataStructure.data(p_purge+1:end, shock_idx) = purged_shock_series;

% 
dataStructure.data = dataStructure.data(p_purge+1:end, :);
dataStructure.dates = dataStructure.dates(p_purge+1:end);
macroVarData = dataStructure.data; 

modelSpec.dataStructure     =dataStructure;
% =========================================================================%

%-------------------------------------------------------------------------%
% 1. ESTIMATE MAIN MODEL & FIXED HYPERPARAMETER COMPARISONS               %
%-------------------------------------------------------------------------%
fprintf('\n>>> Estimating MAIN Result: Sign-Restricted BVAR (Hierarchical, 5 Lags)...\n');
modelSpec.identification = 'SIGN';
IRF_MAIN = estimateSignRestrictedBVAR(modelSpec, opts_hier);

fprintf('\n>>> Estimating Comparison: Sign-Restricted BVAR (Fixed Lambda = 0.2)...\n');
IRF_SIGN_FIXED = estimateSignRestrictedBVAR(modelSpec, opts_fixed);

fprintf('\n>>> Estimating Comparison: Ordered Cholesky BVAR (Fixed Lambda = 0.2)...\n');
modelSpec.identification = 'CHOL';
IRF_CHOL_FIXED = estimate_CHOL_both_bands(modelSpec, opts_fixed);

%-------------------------------------------------------------------------%
% 2. ROBUSTNESS CHECK: RECURSIVE VARIABLE ORDERINGS (SHOCK FIRST VS LAST) %
%-------------------------------------------------------------------------%
shockCol = find(modelSpec.shockVar);
all_indices = 1:numel(varList);
other_indices = all_indices(all_indices ~= shockCol);

% --- Ordering A: Shock Placed  First ---
idx_shock_first = [shockCol, other_indices];
dataStructure_first = dataStructure;
dataStructure_first.data        = macroVarData(:, idx_shock_first);
dataStructure_first.varname     = macroVarLabels(idx_shock_first);
dataStructure_first.varLongName = macroVarNames(idx_shock_first);

modelSpec_first = modelSpec;
modelSpec_first.identification  = 'CHOL';
modelSpec_first.dataStructure   = dataStructure_first;
modelSpec_first.shockSize       = shockSize*double(ismember(dataStructure_first.varname, shockVar))';
modelSpec_first.shockVar        = ismember(dataStructure_first.varname, shockVar);

fprintf('\n>>> Robustness Check: Estimating Ordered Cholesky (Shock First)...\n');
IRF_CHOL_FIRST = estimate_CHOL_both_bands(modelSpec_first, opts_hier);

% --- Ordering B: Shock Placed  Last ---
idx_shock_last = [other_indices, shockCol];
dataStructure_last = dataStructure;
dataStructure_last.data        = macroVarData(:, idx_shock_last);
dataStructure_last.varname     = macroVarLabels(idx_shock_last);
dataStructure_last.varLongName = macroVarNames(idx_shock_last);

modelSpec_last = modelSpec;
modelSpec_last.identification  = 'CHOL';
modelSpec_last.dataStructure   = dataStructure_last;
modelSpec_last.shockSize       = shockSize*double(ismember(dataStructure_last.varname, shockVar))';
modelSpec_last.shockVar        = ismember(dataStructure_last.varname, shockVar);

fprintf('\n>>> Robustness Check: Estimating Ordered Cholesky (Shock Last)...\n');
IRF_CHOL_LAST = estimate_CHOL_both_bands(modelSpec_last, opts_hier);

%-------------------------------------------------------------------------%
% 3. ROBUSTNESS CHECK: LONG LAG SPECIFICATION (20 LAGS)                   %
%-------------------------------------------------------------------------%
fprintf('\n>>> Robustness Check: Estimating Sign-Restricted BVAR with 20 Lags...\n');
modelSpec_lag20 = modelSpec;
modelSpec_lag20.identification = 'SIGN'; 
modelSpec_lag20.nVARlags = 20;
IRF_SIGN_LAG20 = estimateSignRestrictedBVAR(modelSpec_lag20, opts_hier);

%-SAVE REPLICATION DATA---------------------------------------------------%
modelString=[datestr(beginT,'YY'),datestr(endT,'YY')];
outFileName=['IRFs_Robustness_Extended_',modelString,'_',runIdentifier];
if ~exist([pwd '/MATfiles'], 'dir'), mkdir([pwd '/MATfiles']); end
save([pwd '/MATfiles/' outFileName])
disp( ['Estimation routine finished in '  num2str( etime( clock, start_time) ) ' seconds' ] );

 %% =========================================================================%
%                     V I S U A L I Z A T I O N                              %
% =========================================================================%

chartsDir = [pwd '/CHARTS/'];
if ~exist(chartsDir, 'dir'), mkdir(chartsDir); end
Main_Color  = [2, 15, 89]/255;      % Hex #020F59
Alt_Color   = [180, 40, 40]/255;    % Deep Red
varname     = modelSpec.dataStructure.varLongName;
nHorizon    = modelSpec.nHorizons; 

% 


plotTitleMap = containers.Map( ...
    {'netwobs', 'externobs', 'creditspreadobs', 'investobs', 'gdpobs', ...
     'consumptionobs', 'inflationobs', 'interestob', 'govobs'}, ...
    {'Net Worth', 'External Financing', 'Credit Spread', 'Investment', 'GDP', ...
     'Consumption', 'Inflation', 'Interest Rate', 'Government Spending'});

% 

excludeFromPlots = {shockVar};
excludeMask      = false(size(selectN));
for k = 1:numel(selectN)
    if any(strcmpi(macroVarLabels{k}, excludeFromPlots)) || ...
       any(contains(macroVarLabels{k}, excludeFromPlots, 'IgnoreCase', true))
        excludeMask(k) = true;
    end
end
selectN_plot = selectN(~excludeMask);
plotColumns  = ceil(numel(selectN_plot)/2);

% -------------------------------------------------------------------------%
% FIGURE 1: MAIN SPECIFICATION PLOTTED 
% -------------------------------------------------------------------------%
fig1 = figure('Name','Figure 1: Main Model - All Variables (Hierarchical Sign BVAR)'); pln=1; 
for j = selectN_plot
    subplot(2, plotColumns, pln); hold on
    
    fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [IRF_MAIN.irfs_l90(1:nHorizon+1,j)' fliplr(IRF_MAIN.irfs_u90(1:nHorizon+1,j)')], Main_Color,'EdgeColor','none','FaceAlpha',0.09);
    fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [IRF_MAIN.irfs_l68(1:nHorizon+1,j)' fliplr(IRF_MAIN.irfs_u68(1:nHorizon+1,j)')], Main_Color,'EdgeColor','none','FaceAlpha',0.18);
    plot(0:nHorizon, IRF_MAIN.irfs(1:nHorizon+1,j), '-', 'LineWidth', 2.2, 'color', Main_Color);
    
    plot(0:nHorizon, zeros(size(1:nHorizon+1)), 'Color', [0.4, 0.4, 0.4], 'LineWidth', 0.7); xlim([0 nHorizon]); axis tight;
    if isKey(plotTitleMap, lower(macroVarLabels{j}))
        titleStr = plotTitleMap(lower(macroVarLabels{j}));
    else
        titleStr = varname{j};
    end
    title(titleStr,'FontSize',9,'Interpreter','latex'); grid on; ax = gca; ax.YAxis.Exponent = 0;
    pln = pln + 1;
end
set(fig1,'PaperUnits','centimeters','PaperSize',[29 18]); set(fig1,'PaperPosition',[-3.5 0 35 18]);
print(fig1,'-dpdf',[chartsDir runIdentifier '_1_MainAlone.pdf']);

% -------------------------------------------------------------------------%
% PREPARE FOR ROBUSTNESS FIGURES        
% -------------------------------------------------------------------------%
targetVars = {'netwobs', 'externobs', 'creditspreadobs', 'investobs', 'gdpobs'};
plotVarsIdx = [];
for i = 1:numel(targetVars)
    idx = find(strcmpi(macroVarLabels, targetVars{i}) | contains(macroVarLabels, targetVars{i}, 'IgnoreCase', true));
    if ~isempty(idx)
        plotVarsIdx = [plotVarsIdx, idx(1)];
    end
end
% 
% 
if numel(plotVarsIdx) < 5
    plotVarsIdx = selectN_plot(1:min(5, numel(selectN_plot)));
end

% -------------------------------------------------------------------------%
% COMPARISON FIGURES                               %
% Row 1: Main Specification | Row 2: Alternative Specification             %
% -------------------------------------------------------------------------%

altModelsMatrix = {
    IRF_SIGN_FIXED, 'Sign BVAR (Fixed $\lambda_1=0.2$)', '2_Comp_SignFixed', 'NONE', 'Fixed Lambda';
    IRF_CHOL_FIXED, 'Cholesky BVAR (Fixed $\lambda_1=0.2$)', '3_Comp_CholFixed', 'NONE', 'Cholesky, Fixed Lambda';
    IRF_CHOL_FIRST, 'Cholesky BVAR (Shock Ordered First)', '4_Comp_CholFirst', 'FIRST', 'Cholesky, Shock First';
    IRF_CHOL_LAST,  'Cholesky BVAR (Shock Ordered Last)',  '5_Comp_CholLast',  'LAST',  'Cholesky, Shock Last';
    IRF_SIGN_LAG20, 'Sign BVAR (20 Lags Robustness)',       '6_Comp_Lag20',     'NONE', '20 Lags'
};

for a = 1:size(altModelsMatrix, 1)
    current_alt   = altModelsMatrix{a, 1};
    altLabel      = altModelsMatrix{a, 2};
    altFileSuffix = altModelsMatrix{a, 3};
    orderingFlag  = altModelsMatrix{a, 4};
    altPanelLabel = altModelsMatrix{a, 5};
    
    fig_alt = figure('Name', ['Main vs ' altLabel]);
    
    % ---
    ax_row1 = gobjects(1,5);
    for col = 1:5
        j = plotVarsIdx(col);
        ax_row1(col) = subplot(2, 5, col); hold on
        
        fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [IRF_MAIN.irfs_l90(1:nHorizon+1,j)' fliplr(IRF_MAIN.irfs_u90(1:nHorizon+1,j)')], Main_Color,'EdgeColor','none','FaceAlpha',0.09);
        fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [IRF_MAIN.irfs_l68(1:nHorizon+1,j)' fliplr(IRF_MAIN.irfs_u68(1:nHorizon+1,j)')], Main_Color,'EdgeColor','none','FaceAlpha',0.18);
        plot(0:nHorizon, IRF_MAIN.irfs(1:nHorizon+1,j), '-', 'LineWidth', 2.0, 'color', Main_Color);
        
        plot(0:nHorizon, zeros(size(1:nHorizon+1)), 'Color', [0.4, 0.4, 0.4], 'LineWidth', 0.7); xlim([0 nHorizon]); axis tight;
        if isKey(plotTitleMap, lower(macroVarLabels{j}))
            titleStr = plotTitleMap(lower(macroVarLabels{j}));
        else
            titleStr = varname{j};
        end
        title(titleStr,'FontSize',9,'Interpreter','latex'); grid on; ax = gca; ax.YAxis.Exponent = 0;
    end
    
    % --- 
    ax_row2 = gobjects(1,5);
    for col = 1:5
        j = plotVarsIdx(col);
        ax_row2(col) = subplot(2, 5, 5 + col); hold on
        
        % 
        j_target = j; 
        if strcmp(orderingFlag, 'FIRST')
            [~, j_target] = ismember(macroVarLabels(j), modelSpec_first.dataStructure.varname);
        elseif strcmp(orderingFlag, 'LAST')
            [~, j_target] = ismember(macroVarLabels(j), modelSpec_last.dataStructure.varname);
        end
        
        fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [current_alt.irfs_l90(1:nHorizon+1,j_target)' fliplr(current_alt.irfs_u90(1:nHorizon+1,j_target)')], Alt_Color,'EdgeColor','none','FaceAlpha',0.09);
        fill([0:1:nHorizon, fliplr(0:1:nHorizon)], [current_alt.irfs_l68(1:nHorizon+1,j_target)' fliplr(current_alt.irfs_u68(1:nHorizon+1,j_target)')], Alt_Color,'EdgeColor','none','FaceAlpha',0.18);
        plot(0:nHorizon, current_alt.irfs(1:nHorizon+1,j_target), '--', 'LineWidth', 1.8, 'color', Alt_Color);
        
        plot(0:nHorizon, zeros(size(1:nHorizon+1)), 'Color', [0.4, 0.4, 0.4], 'LineWidth', 0.7); xlim([0 nHorizon]); axis tight;
        if isKey(plotTitleMap, lower(macroVarLabels{j}))
            titleStr = plotTitleMap(lower(macroVarLabels{j}));
        else
            titleStr = varname{j};
        end
        title(titleStr,'FontSize',9,'Interpreter','latex'); grid on; ax = gca; ax.YAxis.Exponent = 0;
    end
    
    % ---
    % 
    addPanelLabel(fig_alt, ax_row1, 'Panel A: Main');
    addPanelLabel(fig_alt, ax_row2, ['Panel B: ' altPanelLabel]);
    
    set(fig_alt,'PaperUnits','centimeters','PaperSize',[33 18]); set(fig_alt,'PaperPosition',[0 0 33 18]);
    print(fig_alt,'-dpdf',[chartsDir runIdentifier '_' altFileSuffix '.pdf']);
end