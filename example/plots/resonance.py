# /// script
# requires-python = ">=3.12"
# dependencies = ["matplotlib>=3.10", "numpy>=2"]
# ///
"""Resonance curves for the showcase report, drawn in the theme's matplotlib style."""

import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.ticker import FuncFormatter

root = next(p for p in Path(__file__).resolve().parents if (p / "theme" / "cycler.mplstyle").exists())
sys.path.insert(0, str(root / "theme"))
from cycler_plot import setup

page = setup()

f = np.linspace(0.8, 1.2, 1000)
# The showcase also builds in Finnish, which wants its own labels and decimal commas.
for suffix, xlabel, comma in (("", "Frequency", False), ("-fi", "Taajuus", True)):
    fig, ax = plt.subplots()
    for q in (10, 30, 100):
        ax.plot(f, 1 / np.sqrt(1 + (2 * q * (f - 1)) ** 2), label=f"$Q = {q}$")
    ax.set_xlabel(rf"{xlabel} $f / f_0$")
    ax.set_ylabel(r"$|S_{21}|$")
    if comma:
        ax.xaxis.set_major_formatter(FuncFormatter(lambda v, _: f"{v:.2f}".replace(".", ",")))
        ax.yaxis.set_major_formatter(FuncFormatter(lambda v, _: f"{v:.1f}".replace(".", ",")))
    ax.legend()
    page.save(
        fig,
        Path(__file__).with_name(f"resonance{suffix}.svg"),
        metadata={
            "Title": "Resonance curves",
            "Description": "|S21| of a resonator for Q = 10, 30 and 100",
            "Keywords": ["resonance", "quality factor", "S-parameters"],
            "Rights": "MIT, typst-report-template",
        },
    )
