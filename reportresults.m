%% Report resulst


baseline_results          = load('results_main.mat','oo_');
flex_wages_results        = load('results_flexiblewage_sensitive.mat','oo_');
flex_prices_results       = load('results_flexibleprices_sensitive.mat','oo_');
nohabit_results           = load('results_nohabit_sensitive.mat','oo_');
flex_wages_prices_results = load('results_flexiblewageandprices_sensitive.mat','oo_');

irf_baseline          = baseline_results.oo_.irfs;
irf_flex_wages        = flex_wages_results.oo_.irfs;
irf_flex_prices       = flex_prices_results.oo_.irfs;
irf_nohabit           = nohabit_results.oo_.irfs;
irf_flex_wages_prices = flex_wages_prices_results.oo_.irfs;

tt = 40;

case_labels = { ...
    'Baseline', ...
    'Flexible wages and prices'};

case_irfs = { ...
    irf_baseline, ...
    irf_flex_wages_prices};

case_colors = [ ...
    1   28 107;    % #011C6B
    217   35  68]/255; % #0231BD

%% Main 

plot_vars = {'investobs','AME','netwobs','omegabare','QK','creditspreadobs','gdpobs','K'};

plot_titles = { ...
    '(A) Investment', ...
    '(B) External Finance', ...
    '(C) Net Worth', ...
    '(D) Default Threshold', ...
    '(E) Capital Price', ...
    '(F) Credit Spread', ...
    '(G) Output', ...
    '(H) Capital'};

figure('color','w')
set(0,'defaultfigurecolor',[1 1 1])
set(0,'defaultaxesfontname','cambria math')

for ivar = 1:length(plot_vars)

    subplot(3,3,ivar)
    hold on

    irf_name = [plot_vars{ivar},'_e10'];

    for icase = 1:length(case_irfs)

        this_irf = case_irfs{icase};

        if isfield(this_irf,irf_name)
            plot(1:tt,this_irf.(irf_name)(1:tt)*100, ...
                'LineWidth',2.4, ...
                'Color',case_colors(icase,:));
        end

    end

    plot(1:tt,zeros(size(1:tt)),'--','LineWidth',1,'Color',[120 120 120]/255)

    title(plot_titles{ivar},'interpreter','latex')
    xlabel('Quarters','FontSize',14)

    if ivar==1 || ivar==4 || ivar==7
        ylabel('% Devi. from the ss')
    end

    ax = gca;
    ax.YAxis.Exponent = 0;
    ax.FontSize = 8;

    grid on
    axis tight

    if ivar==1
        legend(case_labels,'FontSize',6,'Location','best')
    end

end

exportgraphics(gcf,'sensitivity_compare_main_irfs_e10.pdf','ContentType','vector');                    




%%

fixed_results    = load('fixed_kk_monetary_policy_irfs.mat','fixed_kk_monetary_irfs');

fixed_kk_monetary_irfs = struct;

% monetary-policy IRFs 
fixed_kk_monetary_irfs.baseline = baseline_results.oo_.irfs;


% Fixed-collateral limit IRFs 
fixed_kk_monetary_irfs.fixed_kk = fixed_results.fixed_kk_monetary_irfs.fixed_kk;

kk_case_names  = {'baseline','fixed_kk'};
kk_case_labels = {'Baseline','Fixed collateral limit $\kappa$'};

tt = 40;

plot_vars = {'investobs','AME','netwobs','omegabare','QK','creditspreadobs','gdpobs','K'};

plot_titles = { ...
    '(A) Investment', ...
    '(B) External Finance', ...
    '(C) Net Worth', ...
    '(D) Default Threshold', ...
    '(E) Capital Price', ...
    '(F) Credit Spread', ...
    '(G) Output', ...
    '(H) Capital'};

case_colors = [ ...
    217   35  68;     % #D92344
      1   28 107]/255; % #011C6B

figure('color','w')
set(0,'defaultfigurecolor',[1 1 1])
set(0,'defaultaxesfontname','cambria math')

for ivar = 1:length(plot_vars)

    subplot(3,3,ivar)
    hold on

    irf_name = [plot_vars{ivar},'_e13'];

    for icase = 1:length(kk_case_names)

        this_case = kk_case_names{icase};
        this_irf  = fixed_kk_monetary_irfs.(this_case);

        if isfield(this_irf,irf_name)
            plot(1:tt,this_irf.(irf_name)(1:tt)*100, ...
                'LineWidth',2.6, ...
                'Color',case_colors(icase,:));
        else
            warning(['Missing IRF: ',irf_name,' for case ',this_case]);
        end

    end

    plot(1:tt,zeros(size(1:tt)),'--','LineWidth',1,'Color',[120 120 120]/255)

    title(plot_titles{ivar},'interpreter','latex')
    xlabel('Quarters','FontSize',14)

    if ivar==1 || ivar==4 || ivar==7
        ylabel('% Devi. from the ss')
    end

    ax = gca;
    ax.YAxis.Exponent = 0;
    ax.FontSize = 8;

    grid on
    axis tight

    if ivar==1
        legend(kk_case_labels,'FontSize',7,'Location','best')
    end

end


exportgraphics(gcf,'fixed_kk_monetary_policy_irfs.pdf','ContentType','vector');


save('fixed_kk_monetary_policy_irfs_combined.mat', ...
     'fixed_kk_monetary_irfs', ...
     'kk_case_names', ...
     'kk_case_labels');




%%



%% LOAD SENSITIVITY RESULTS: CAPITAL ADJUSTMENT COST AND BANKRUPTCY LOSS

sens_results = load('results_adjcost_bankruptcy_sensitive.mat');

irf_baseline          = baseline_results.oo_.irfs;
irf_low_adjcost       = sens_results.irf_0_low_adjcost;
irf_high_adjcost      = sens_results.irf_0_high_adjcost;
irf_low_bankruptcy    = sens_results.irf_0_low_bankruptcy_loss;
irf_high_bankruptcy   = sens_results.irf_0_high_bankruptcy_loss;

tt = 40;

plot_vars = {'investobs','AME','netwobs','omegabare','QK','credit_spreadV','gdpobs','K'};

plot_titles = { ...
    '(A) Investment', ...
    '(B) External Finance', ...
    '(C) Net Worth', ...
    '(D) Default Threshold', ...
    '(E) Capital Price', ...
    '(F) Credit Spread', ...
    '(G) Output', ...
    '(H) Capital'};


%% CAPITAL ADJUSTMENT COST SENSITIVITY

case_labels = { ...
    'Baseline', ...
    'Low adj. cost', ...
    'High adj. cost'};

case_irfs = { ...
    irf_baseline, ...
    irf_low_adjcost, ...
    irf_high_adjcost};

case_colors = [ ...
      1   28 107;    % baseline
     33  113 181;    % low adjustment cost
    217   35  68]/255; % high adjustment cost

figure('color','w')
set(0,'defaultfigurecolor',[1 1 1])
set(0,'defaultaxesfontname','cambria math')

for ivar = 1:length(plot_vars)

    subplot(3,3,ivar)
    hold on

    irf_name = [plot_vars{ivar},'_e10'];

    for icase = 1:length(case_irfs)

        this_irf = case_irfs{icase};

        if isfield(this_irf,irf_name)
            plot(1:tt,this_irf.(irf_name)(1:tt)*100, ...
                'LineWidth',2.4, ...
                'Color',case_colors(icase,:));
        end

    end

    plot(1:tt,zeros(size(1:tt)),'--','LineWidth',1,'Color',[120 120 120]/255)

    title(plot_titles{ivar},'interpreter','latex')
    xlabel('Quarters','FontSize',14)

    if ivar==1 || ivar==4 || ivar==7
        ylabel('% Devi. from the ss')
    end

    ax = gca;
    ax.YAxis.Exponent = 0;
    ax.FontSize = 8;

    grid on
    axis tight

    if ivar==1
        legend(case_labels,'FontSize',6,'Location','best')
    end

end

exportgraphics(gcf,'sensitivity_adjcost_main_irfs_e10.pdf','ContentType','vector');




%% BANKRUPTCY LOSS SENSITIVITY

case_labels = { ...
    'Baseline', ...
    'Low bankr. loss', ...
    'High bankr. loss'};

case_irfs = { ...
    irf_baseline, ...
    irf_low_bankruptcy, ...
    irf_high_bankruptcy};

case_colors = [ ...
      1   28 107;    % baseline
     33  113 181;    % low bankruptcy loss
    217   35  68]/255; % high bankruptcy loss

figure('color','w')
set(0,'defaultfigurecolor',[1 1 1])
set(0,'defaultaxesfontname','cambria math')

for ivar = 1:length(plot_vars)

    subplot(3,3,ivar)
    hold on

    irf_name = [plot_vars{ivar},'_e10'];

    for icase = 1:length(case_irfs)

        this_irf = case_irfs{icase};

        if isfield(this_irf,irf_name)
            plot(1:tt,this_irf.(irf_name)(1:tt)*100, ...
                'LineWidth',2.4, ...
                'Color',case_colors(icase,:));
        end

    end

    plot(1:tt,zeros(size(1:tt)),'--','LineWidth',1,'Color',[120 120 120]/255)

    title(plot_titles{ivar},'interpreter','latex')
    xlabel('Quarters','FontSize',14)

    if ivar==1 || ivar==4 || ivar==7
        ylabel('% Devi. from the ss')
    end

    ax = gca;
    ax.YAxis.Exponent = 0;
    ax.FontSize = 8;

    grid on
    axis tight

    if ivar==1
        legend(case_labels,'FontSize',6,'Location','best')
    end

end

exportgraphics(gcf,'sensitivity_bankruptcy_main_irfs_e10.pdf','ContentType','vector');


%%
load('results_main.mat');



fit_vars   = {'gdpobs','consumptionobs','investobs','externobs'};
fit_labels = {'Output','Consumption','Investment','External financing'};

nFit = length(fit_vars);
output_id = 1;   % gdpobs is first in fit_vars -> "Delta Output"


model_std  = NaN(1,nFit);
model_corr = NaN(1,nFit);
model_ac1  = NaN(1,nFit);

for i = 1:nFit
    model_std(i) = 100*sqrt(oo_.var(i,i));            % in percent
end

Sigma = oo_.var;
Corr = Sigma ./ sqrt(diag(Sigma)*diag(Sigma)');

for i = 1:nFit
    model_corr(i) = Corr(output_id,i);
end


for i = 1:nFit
    model_ac1(i) = oo_.autocorr{1}(i,i);
end

%% 


have_dataset = false;
try
    if exist('dataset_','var') && ~isempty(dataset_)
        ds_names = dataset_.name;
        ds_data  = dataset_.data;
        have_dataset = true;
    end
catch
    have_dataset = false;
end

if have_dataset
    data_series = NaN(size(ds_data,1), nFit);
    for i = 1:nFit
        vname = fit_vars{i};
        cidx = find(strcmp(ds_names, vname), 1);
        if isempty(cidx)
            error(['Variable ' vname ' not found in dataset_ (estimation sample). ' ...
                   'Check varobs / datafile variable names.']);
        end
        data_series(:,i) = ds_data(:,cidx);
    end
else
    %  macrodata2026.mat
    % stores each varobs series as a field named exactly like the varobs
    % entry (e.g. data_struct.gdpobs, data_struct.consumptionobs, ...).
    data_struct = load('macrodata2026.mat');
    data_series = NaN(0,nFit);
    for i = 1:nFit
        vname = fit_vars{i};
        if isfield(data_struct, vname)
            data_series(1:length(data_struct.(vname)),i) = data_struct.(vname)(:);
        else
            error(['Variable ' vname ' not found in macrodata2026.mat or in dataset_. ' ...
                   'Check the variable names stored in the datafile.']);
        end
    end
    data_series = data_series(all(~isnan(data_series),2),:);   %
end

% 

data_std  = 100*std(data_series,0,1);

data_corr_matrix = corr(data_series);
data_corr = data_corr_matrix(output_id,:);

data_ac1 = NaN(1,nFit);
for i = 1:nFit
    s  = data_series(2:end,i);
    l  = data_series(1:end-1,i);
    cc = corrcoef(s,l);
    data_ac1(i) = cc(1,2);
end

save('model_fit_moments.mat','fit_vars','fit_labels', ...
     'model_std','model_corr','model_ac1', ...
     'data_std','data_corr','data_ac1');

%% export the LaTeX table (Panel A / B / C, Model vs Data)

fid = fopen('model_fit_table.tex','w');

fprintf(fid,'%% Auto-generated by Dynare/MATLAB\n');
fprintf(fid,'%% Requires: \\usepackage{booktabs} (or just \\hline / \\addlinespace)\n\n');

fprintf(fid,'\\begin{table}[!htbp]\n');
fprintf(fid,'\\centering\n');
fprintf(fid,'\\caption{Model fit: standard deviations, correlation with output growth, and autocorrelation}\n');
fprintf(fid,'\\label{tab:model_fit}\n');
fprintf(fid,'\\small\n');
fprintf(fid,'\\begin{tabular}{lccccccccc}\n');
fprintf(fid,'\\hline\\hline\n');

fprintf(fid,' ');
for i = 1:nFit
    fprintf(fid,' & \\multicolumn{1}{l}{ \\textit{%s} } ', fit_labels{i});
end
fprintf(fid,' \\\\ [1ex]\n');
fprintf(fid,'\\hline \\addlinespace[1ex]\n');

fprintf(fid,'\\multicolumn{%d}{l}{\\textit{Panel A: Standard Deviation}}     \\\\ \n', nFit+1);
fprintf(fid,'Model  ');
for i = 1:nFit
    fprintf(fid,' & %.2f', model_std(i));
end
fprintf(fid,' \\\\ \n');
fprintf(fid,'Data:  ');
for i = 1:nFit
    fprintf(fid,' & %.2f', data_std(i));
end
fprintf(fid,' \\\\ [1ex]\n');
fprintf(fid,'\\hline \\addlinespace[1ex]\n');

fprintf(fid,'\\multicolumn{%d}{l}{\\textit{Panel B: Correl. with $\\Delta$ Output}}       \\\\ \n', nFit+1);
fprintf(fid,'Model ');
for i = 1:nFit
    fprintf(fid,' & %.2f', model_corr(i));
end
fprintf(fid,' \\\\ \n');
fprintf(fid,'Data  ');
for i = 1:nFit
    fprintf(fid,' & %.2f', data_corr(i));
end
fprintf(fid,' \\\\  [1ex]\n');
fprintf(fid,'\\hline \\addlinespace[1ex]\n');

fprintf(fid,'\\multicolumn{%d}{l}{\\textit{Panel C: First Order Autocorrel.}}    \\\\ \n', nFit+1);
fprintf(fid,'Model  ');
for i = 1:nFit
    fprintf(fid,' & %.2f', model_ac1(i));
end
fprintf(fid,' \\\\ \n');
fprintf(fid,'Data  ');
for i = 1:nFit
    fprintf(fid,' & %.2f', data_ac1(i));
end
fprintf(fid,' \\\\ \n');
fprintf(fid,'\\hline\\hline\n');

fprintf(fid,'\\end{tabular}\n');
fprintf(fid,'\\end{table}\n');

fclose(fid);

disp(' ');
disp('LaTeX table exported to model_fit_table.tex');
