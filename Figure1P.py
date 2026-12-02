# -*- coding: utf-8 -*-
"""
"""



#%%
import numpy as np
import matplotlib.pyplot as plt
import datetime
import numpy 
import numpy as np
import pandas
import pandas as pd
import addfips
import seaborn 
import matplotlib
import matplotlib.pyplot as plt
from pandas import DataFrame
import seaborn 
import seaborn as sns
import matplotlib
import matplotlib.pyplot as plt
from pandas import DataFrame
import regex as re
import spacy
import csv
import statistics
import numpy as np
import pandas as pd
from linearmodels import PanelOLS
from linearmodels import RandomEffects
from linearmodels.panel import PooledOLS
import statsmodels
from statsmodels.sandbox.regression import gmm
import statsmodels.api as sm

import numpy as np
import pandas as pd
#import plotly
#import plotly.plotly as py
#import plotly.tools as tls
#import plotly.figure_factory as ff
#import plotly.graph_objs as go
import addfips





import numpy 
import numpy as np
import pandas

import pandas as pd
#import plotly.plotly as py
#import plotly.tools as tls
#import plotly.figure_factory as ff

#import plotly
#import plotly.graph_objs as go

import addfips
#%%

from linearmodels import PanelOLS
#%%
from linearmodels import RandomEffects

from linearmodels.panel import PooledOLS
#%%
import statsmodels
import statsmodels.api as sm
#%%
from linearmodels.panel import compare

#%%

import seaborn 
import seaborn as sns

#%%
import matplotlib
import matplotlib.pyplot as plt

#%%
import statsmodels.api
#%%
import statsmodels.api as sm
#%%
from statsmodels.compat.numpy import NP_LT_123
#%%
import statsmodels.formula.api as smf
#%%
from pandas import DataFrame
import statsmodels.formula.api as smf
#from statsmodels.iolib.summary2 import summary_col

import regex as re
#%%
import spacy
import csv

import seaborn as sns
#%%

from matplotlib import pyplot as plt



import matplotlib
import matplotlib.pyplot as plt


decjmp = pd.read_csv('data_coll_jmp_output2.csv', sep=',')
#%%


#%%

#%%  USNPxx BUSLOANSNSAxx dtxx GDPxx
x = decjmp['dtxx']
y1 = decjmp['USNPxx']
y2 = decjmp['BUSLOANSNSAxx']
y3 = decjmp['GDPxx']

y5=  decjmp['BUSLOANSNSAxx']/decjmp['GDPxx']*100
#%%

#%%

#%%
import matplotlib.style as style
style.available

style.use('fivethirtyeight')
#%%  I divid the y1/1000000   to convert from thousands to billions
# Plot Line1 (Left Y Axis)
fig, ax1 = plt.subplots(1,1,figsize=(16,9), dpi= 80)

ax1.plot(x, y1/1000000, color='#223F59')
# Decorations
# ax1 (left Y axis)
ax1.set_xlabel('Year', fontsize=30)
ax1.tick_params(axis='x', rotation=0, labelsize=23)

# Plot Line2 (Right Y Axis)
ax2 = ax1.twinx()  # instantiate a second axes that shares the same x-axis
ax2.plot(x, y2, color='#5890A6')


ax1.set_ylabel(("Total Nonperforming Loans  (Billions of \$)"), color='#223F59', fontsize=39)
ax1.tick_params(axis='y', rotation=0, labelcolor='#223F59', labelsize=23 )
ax2.grid(None)

# ax2 (right Y axis)
ax2.set_ylabel("Commercial and Industrial Loans (Billions of \$)", color='#5890A6', fontsize=39)
ax2.tick_params(axis='y', labelcolor='#5890A6', labelsize=23)
ax2.set_xticks(np.arange(0, len(x), 20))
ax2.set_xticklabels(x[::20], rotation=90, fontdict={'fontsize':39})



#ax1.yaxis.set_major_formatter(ScalarFormatter(useMathText=False))  # Ensure non-exponential formatting

ax1.ticklabel_format(axis='y', style='plain')  # Disable scientific notation


#ax2.ticklabel_format(axis='y', style='plain')  # Disable scientific notation
#ax2.yaxis.set_major_formatter(ScalarFormatter(useMathText=False))  # Ensure non-exponential formatting


fig.tight_layout()
plt.savefig('Fig1Panela.pdf', bbox_inches='tight',transparent=True)

#%%


# Plot Line1 (Left Y Axis)
fig, ax1 = plt.subplots(1,1,figsize=(16,9), dpi= 80)
ax1.plot(x, y5, color='#223F59')


# Decorations
# ax1 (left Y axis)
ax1.set_xlabel('Year', fontsize=30)
ax1.tick_params(axis='x', rotation=0, labelsize=23)
ax1.set_ylabel("Loans/GDP (\%)", color='#223F59', fontsize=39)
ax1.tick_params(axis='y', rotation=0, labelcolor='#223F59', labelsize=23 )
ax2.grid(None)

# ax2 (right Y axis)
ax1.set_xticks(np.arange(0, len(x), 20))
#ax1.set_xticklabels(x[::20], rotation=90, fontdict={'fontsize':39})




fig.tight_layout()
plt.savefig('Fig1Panelb.pdf', bbox_inches='tight',transparent=True)
