NEURON {
    POINT_PROCESS NMDA
    RANGE tau_rise, tau_decay, e, g, gmax, i, mg, alpha
    NONSPECIFIC_CURRENT i
}

UNITS {
    (mV) = (millivolt)
    (nA) = (nanoamp)
    (uS) = (microsiemens)
    (mM) = (milli/liter)
}

PARAMETER {
    tau_rise = 9 (ms)     : rise time constant
    tau_decay = 50 (ms)   : decay time constant
    alpha = 0.5 (/ms)     : transition rate from x to s
    e = 0 (mV)            : reversal potential
    gmax = 0.001 (uS)     : maximal conductance
    mg = 1.0 (mM)         : external Mg2+ concentration
}

ASSIGNED {
    v (mV)
    i (nA)
    g (uS)
    B         : Mg2+ block factor
}

STATE {
    x
    s
}

INITIAL {
    x = 0
    s = 0
}

BREAKPOINT {
    SOLVE states METHOD cnexp

    B = 1 / (1 + (mg / 3.57) * exp(-0.062 * v))  : Mg2+ block

    g = gmax * s * B
    i = g * (v - e)
}

DERIVATIVE states {
    x' = -x / tau_rise
    s' = -s / tau_decay + alpha * x * (1 - s)
}

NET_RECEIVE(weight (uS)) {
    x = x + weight
}
