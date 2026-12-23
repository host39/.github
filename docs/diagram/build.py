"""Draws the repository map of the organization page, once for each GitHub theme.

`python3 docs/diagram/build.py` writes the SVG files, `--check` fails when they are stale.
"""

import sys
from html import escape
from pathlib import Path

FOLDER = Path(__file__).parent
WIDTH, HEIGHT = 1000, 830
FONT = "Inter, -apple-system, 'Segoe UI', 'Noto Sans', Helvetica, Arial, sans-serif"

THEMES = {
    "light": {
        "page": "#F7F5F0", "panel": "#FFFFFF", "edge": "#C5CFD6", "card": "#EDF1F4",
        "text": "#23303A", "quiet": "#53636F", "bar": "#23303A", "on_bar": "#FFFFFF",
        "on_bar_quiet": "#DCE3E8", "ember": "#B4573A", "sage": "#3F7359",
    },
    "dark": {
        "page": "#182129", "panel": "#202C35", "edge": "#445663", "card": "#2C3A45",
        "text": "#F7F5F0", "quiet": "#B3C0C9", "bar": "#DCE3E8", "on_bar": "#23303A",
        "on_bar_quiet": "#41525E", "ember": "#F0957C", "sage": "#8CC2A5",
    },
}

# Name, what it does, whether it has an MCP server.
PLANNING = [
    ("Milestones", "Long-term projects", True),
    ("Taskies", "Daily to-do list", True),
    ("Habits", "Daily routines", False),
]
EVERYDAY = [
    ("Rolodex", "Contacts", True),
    ("Fairshare", "Shared expenses", True),
    ("NetworthDB", "Personal finances", True),
    ("Homebeats", "Music library", True),
    ("Morpheus", "Sleep tracking", True),
    ("Chisel", "Home interiors", True),
    ("Fileso", "Files", False),
    ("Inkspace", "Office documents", False),
    ("Neighborhood", "Housing community", False),
]


class Drawing:
    def __init__(self, theme):
        self.color = theme
        self.parts = []

    def box(self, x, y, width, height, fill, edge=None, radius=12):
        stroke = f' stroke="{self.color[edge]}" stroke-width="1.5"' if edge else ""
        self.parts.append(
            f'<rect x="{x}" y="{y}" width="{width}" height="{height}" rx="{radius}" '
            f'fill="{self.color[fill]}"{stroke}/>'
        )

    def text(self, x, y, value, size=14, fill="text", weight=400, anchor="start"):
        self.parts.append(
            f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{weight}" '
            f'fill="{self.color[fill]}" text-anchor="{anchor}">{escape(value)}</text>'
        )

    def arrow(self, path, color="quiet", planned=False, both=False):
        dash = ' stroke-dasharray="6 5"' if planned else ""
        start = f' marker-start="url(#{color})"' if both else ""
        self.parts.append(
            f'<path d="{path}" fill="none" stroke="{self.color[color]}" stroke-width="2"'
            f'{dash}{start} marker-end="url(#{color})"/>'
        )

    def card(self, x, y, width, height, name, about, mcp=False):
        self.box(x, y, width, height, "card", radius=10)
        self.text(x + 14, y + 23, name, 15, weight=600)
        self.text(x + 14, y + 42, about, 13, "quiet")
        if mcp:
            self.dot(x + width - 16, y + 17)

    def dot(self, x, y):
        self.parts.append(f'<circle cx="{x}" cy="{y}" r="5" fill="{self.color["ember"]}"/>')

    def render(self):
        markers = "".join(
            f'<marker id="{name}" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" '
            f'markerHeight="6" orient="auto-start-reverse">'
            f'<path d="M0 0 10 5 0 10z" fill="{self.color[name]}"/></marker>'
            for name in ("quiet", "ember", "sage")
        )
        body = "\n".join(self.parts)
        return (
            f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {WIDTH} {HEIGHT}" '
            f'width="{WIDTH}" height="{HEIGHT}" role="img" font-family="{FONT}">\n'
            f"<title>How the Host39 repositories fit together</title>\n"
            f"<defs>{markers}</defs>\n{body}\n</svg>\n"
        )


def draw(theme):
    d = Drawing(theme)
    d.box(0, 0, WIDTH, HEIGHT, "page", radius=16)

    # Deployment
    d.box(24, 24, 952, 78, "bar")
    d.text(48, 57, "Infraflow", 20, "on_bar", 700)
    d.text(48, 82, "Builds the homelab from text files, one command per machine", 14, "on_bar_quiet")
    d.text(952, 57, "Today: Debian, firewall, Tailscale, Docker, nginx, Nextcloud", 14, "on_bar_quiet", anchor="end")
    d.text(952, 82, "Planned: the Host39 apps and Headquarter", 14, "on_bar_quiet", anchor="end")
    d.arrow("M306 102V160", planned=True)
    d.text(320, 137, "will deploy", 13, "quiet")
    d.arrow("M856 102V160", planned=True)
    d.text(870, 137, "will deploy", 13, "quiet")

    # Applications
    d.box(24, 164, 564, 468, "panel", "edge", 16)
    d.text(44, 194, "Self-Hosted Apps", 17, weight=700)
    d.dot(418, 189)
    d.text(430, 194, "has an MCP server", 13, "quiet")
    for index, (name, about, mcp) in enumerate(PLANNING):
        d.card(44 + index * 188, 212, 148, 56, name, about, mcp)
    d.arrow("M195 240H229", "sage", both=True)
    d.arrow("M383 240H417", "sage", both=True)
    d.arrow("M118 270V292H494V272", "sage")
    d.text(306, 312, "optional links between tasks, plans and habits", 13, "sage", anchor="middle")
    for index, (name, about, mcp) in enumerate(EVERYDAY):
        row, column = divmod(index, 3)
        d.card(44 + column * 179, 330 + row * 66, 166, 56, name, about, mcp)
    d.box(44, 548, 524, 64, "card", "ember", 10)
    d.text(60, 575, "Copilot", 16, weight=700)
    d.text(60, 597, "One chat for all your AI models. Can use anything with an MCP server.", 13, "quiet")

    # Network and monitoring
    d.box(736, 164, 240, 468, "panel", "edge", 16)
    d.text(756, 194, "Network and Monitoring", 17, weight=700)
    d.box(756, 212, 200, 106, "card", radius=10)
    d.text(772, 239, "ZTNET", 16, weight=700)
    d.dot(940, 229)
    for line, value in enumerate(["The private network,", "on Tailscale or Headscale:", "phones, computers, routers"]):
        d.text(772, 261 + line * 18, value, 13, "quiet")
    d.box(756, 408, 200, 124, "card", radius=10)
    d.text(772, 435, "Headquarter", 16, weight=700)
    d.dot(940, 425)
    for line, value in enumerate(["The control room:", "app portal, health, logs,", "and a small agent on", "each device"]):
        d.text(772, 457 + line * 18, value, 13, "quiet")
    d.arrow("M800 320V404", planned=True)
    d.text(812, 348, "can add the", 13, "quiet")
    d.text(812, 365, "Headquarter agent,", 13, "quiet")
    d.text(812, 382, "once released", 13, "quiet")

    # Between the two groups
    d.arrow("M754 262H592")
    d.text(662, 233, "private way in", 13, "quiet", anchor="middle")
    d.text(662, 251, "from anywhere", 13, "quiet", anchor="middle")
    d.arrow("M754 470H592")
    d.text(662, 441, "watches health,", 13, "quiet", anchor="middle")
    d.text(662, 459, "containers, logs", 13, "quiet", anchor="middle")
    d.arrow("M568 580H732", "ember")
    d.text(662, 569, "asks over MCP", 13, "ember", anchor="middle")

    # Shared foundation and tools on their own
    d.arrow("M306 668V636")
    d.arrow("M856 668V536")
    d.box(24, 670, 952, 50, "card", "edge")
    d.text(44, 701, "RSAuth", 16, weight=700)
    d.text(112, 701, "Sign-in and encryption library built into every app, Headquarter and SSHable", 14, "quiet")
    d.text(956, 701, "atb00ker/rsauth", 13, "quiet", anchor="end")
    d.arrow("M260 720V744")
    d.card(24, 748, 470, 56, "SSHable", "Remembers how to sign in to every machine. Runs on your computer.")
    d.card(506, 748, 470, 56, "Wikilab", "A beginner's guide to homelabs. Planned, nothing to read yet.")
    return d.render()


def main():
    stale = []
    for name, theme in THEMES.items():
        path = FOLDER / f"repositories-{name}.svg"
        drawing = draw(theme)
        if "--check" not in sys.argv:
            path.write_text(drawing, encoding="utf-8")
        elif not path.exists() or path.read_text(encoding="utf-8") != drawing:
            stale.append(path.name)
    if stale:
        sys.exit(f"Run python3 docs/diagram/build.py: {', '.join(stale)} out of date")


if __name__ == "__main__":
    main()
