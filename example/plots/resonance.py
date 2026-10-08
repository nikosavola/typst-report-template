# /// script
# requires-python = ">=3.12"
# dependencies = ["matplotlib>=3.10", "numpy>=2"]
# ///
"""Resonance curves for the showcase report, drawn in the theme's matplotlib style."""

import logging
from pathlib import Path

from matplotlib import font_manager
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter
import numpy as np

# Libertinus Math ships Regular only, so bold math just falls back to it; the warning is noise.
logging.getLogger("matplotlib.font_manager").addFilter(
    lambda record: "Failed to find font weight" not in record.msg
)

root = next(p for p in Path(__file__).resolve().parents if (p / "theme" / "cycler.mplstyle").exists())
for pattern in ("*.otf", "*.ttf"):
    for font in (root / "fonts").glob(pattern):
        font_manager.fontManager.addfont(font)
plt.style.use(root / "theme" / "cycler.mplstyle")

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
    fig.savefig(
        Path(__file__).with_name(f"resonance{suffix}.svg"),
        # Date stays out so an unchanged plot gives an unchanged file.
        metadata={
            "Date": None,
            "Title": "Resonance curves",
            "Description": "|S21| of a resonator for Q = 10, 30 and 100",
            "Keywords": ["resonance", "quality factor", "S-parameters"],
            "Rights": "MIT, typst-report-template",
        },
    )
