"""Matplotlib setup for figures whose text matches the body text of a cycler report.

Figures are drawn with 8 pt text on a canvas 8/11 of the text width. Saved SVGs declare the size they should have on
the page, so ``image("plot.svg")`` without a width shows 11 pt text at any figure width. Typical use::

    from cycler_plot import setup

    page = setup()
    fig, ax = plt.subplots(figsize=(page.width(0.7), 2.0))
    ...
    page.save(fig, Path(__file__).with_name("plot.svg"))
"""

import dataclasses
import io
import logging
import re
from pathlib import Path
from typing import Any

import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.figure import Figure

THEME = Path(__file__).resolve().parent
MM_PER_INCH = 25.4


@dataclasses.dataclass(frozen=True, slots=True, kw_only=True)
class Page:
    """Body text size and text width of the report the figures go into.

    Attributes:
        body_pt: Body text size in pt, the ``font-size`` of ``cycler-report``.
        text_width_mm: Text width in mm. A4 with the default 2.4 cm side margins gives 162 mm.
        draw_pt: Text size the figures are drawn with, the ``font.size`` of ``cycler.mplstyle``.
    """

    body_pt: float = 11.0
    text_width_mm: float = 162.0
    draw_pt: float = 8.0

    @property
    def scale(self) -> float:
        """Ratio of the drawn size to the size on the page."""
        return self.draw_pt / self.body_pt

    def width(self, fraction: float = 1.0) -> float:
        """Figure width in inches for a figure that takes ``fraction`` of the text width on the page."""
        return fraction * self.text_width_mm / MM_PER_INCH * self.scale

    def save(self, fig: Figure, path: Path, **kwargs: Any) -> None:
        """Save ``fig`` and close it. An SVG gets its page size, so Typst places it without a width.

        Args:
            fig: Figure to save.
            path: Output file. The suffix picks the format.
            **kwargs: Passed on to ``Figure.savefig``.
        """
        if path.suffix != ".svg":
            fig.savefig(path, **kwargs)
            plt.close(fig)
            return
        kwargs.setdefault("metadata", {}).setdefault("Date", None)
        buf = io.StringIO()
        fig.savefig(buf, format="svg", **kwargs)
        plt.close(fig)
        # The viewBox keeps the drawing, the width and height attributes set its size on the page.
        header, rest = _split_svg_tag(buf.getvalue())
        header = re.sub(
            r'\b(width|height)="([\d.]+)pt"',
            lambda m: f'{m[1]}="{float(m[2]) / self.scale:.2f}pt"',
            header,
        )
        path.write_text(header + rest, encoding="utf-8")


def _split_svg_tag(svg: str) -> tuple[str, str]:
    """Split an SVG document after its opening ``<svg ...>`` tag."""
    end = svg.index(">", svg.index("<svg")) + 1
    return svg[:end], svg[end:]


def setup(**page: float) -> Page:
    """Register the theme fonts, apply ``cycler.mplstyle`` and return the page the figures are sized for.

    Args:
        **page: Overrides for the fields of ``Page``, e.g. ``body_pt=10`` or ``text_width_mm=150``.

    Returns:
        The page, for ``Page.width`` and ``Page.save``.
    """
    # Libertinus Math ships Regular only, so bold math falls back to it, and the warning is noise.
    logging.getLogger("matplotlib.font_manager").addFilter(
        lambda record: "Failed to find font weight" not in record.getMessage()
    )
    fonts = next((p / "fonts" for p in THEME.parents if (p / "fonts").is_dir()), None)
    if fonts is not None:
        for font in fonts.glob("*"):
            if font.suffix in {".otf", ".ttf"}:
                font_manager.fontManager.addfont(font)
    plt.style.use(THEME / "cycler.mplstyle")
    result = Page(**page)
    plt.rcParams["font.size"] = result.draw_pt
    plt.rcParams["figure.figsize"] = (result.width(), plt.rcParams["figure.figsize"][1])
    return result
