# %%

import pandas as pd
import sqlite3

# %% Atividades
df1 = pd.read_excel('modulo15/atividades.xlsx')

# %%
conn1 = sqlite3.connect('ecoviagens.db')

# %%
df1.to_sql('atividades', conn1, index=False)
conn1.close()

# %% Avaliações
df2 = pd.read_excel('modulo15/avaliacoes.xlsx')

# %%
conn2 = sqlite3.connect('ecoviagens.db')

# %%
df2.to_sql('avaliacoes', conn2, index=False)
conn2.close()

# %% Clientes
df3 = pd.read_excel('modulo15/clientes.xlsx')

# %%
conn3 = sqlite3.connect('ecoviagens.db')

# %%
df3.to_sql('clientes', conn3, index=False)
conn3.close()

# %% Hospedagens
df4 = pd.read_excel('modulo15/hospedagens.xlsx')

# %%
conn4 = sqlite3.connect('ecoviagens.db')

# %%
df4.to_sql('hospedagens', conn4, index=False)
conn4.close()

# %% Oferta Prática
df5 = pd.read_excel('modulo15/oferta_pratica.xlsx')

# %%
conn5 = sqlite3.connect('ecoviagens.db')

# %%
df5.to_sql('oferta_pratica', conn5, index=False)
conn5.close()

# %% Ofertas
df6 = pd.read_excel('modulo15/ofertas.xlsx')

# %%
conn6 = sqlite3.connect('ecoviagens.db')

# %%
df6.to_sql('ofertas', conn6, index=False)
conn6.close()

# %% Operadores
df7 = pd.read_excel('modulo15/operadores.xlsx')

# %%
conn7 = sqlite3.connect('ecoviagens.db')

# %%
df7.to_sql('operadores', conn7, index=False)
conn7.close()

# %% Práticas Sustentáveis
df8 = pd.read_excel('modulo15/praticas_sustentaveis.xlsx')

# %%
conn8 = sqlite3.connect('ecoviagens.db')

# %%
df8.to_sql('praticas_sustentaveis', conn8, index=False)
conn8.close()

# %% Reservas
df9 = pd.read_excel('modulo15/reservas.xlsx')

# %%
conn9 = sqlite3.connect('ecoviagens.db')

# %%
df9.to_sql('reservas', conn9, index=False)
conn9.close()