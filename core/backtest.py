import numpy as np


def backtest(df):

    returns = df["Returns"].dropna()

    equity = (1 + returns).cumprod()

    sharpe = np.sqrt(252) * returns.mean() / returns.std()

    max_dd = (equity / equity.cummax() - 1).min()

    return sharpe, max_dd, equity