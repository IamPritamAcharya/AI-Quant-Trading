import numpy as np


def risk_parity(returns):

    cov = returns.cov()

    inv_vol = 1 / np.sqrt(np.diag(cov))

    weights = inv_vol / np.sum(inv_vol)

    return weights