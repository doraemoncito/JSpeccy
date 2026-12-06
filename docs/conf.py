"""Sphinx configuration for the JSpeccy documentation platform."""

from datetime import datetime

project = "JSpeccy Documentation"
author = "JSpeccy Project"
# Keep the copyright year current without requiring an annual configuration edit.
copyright = f"{datetime.now().year}"
release = "1.0.2"
version = release

extensions = [
    "myst_parser",
    "sphinxcontrib.mermaid",
    "sphinx.ext.intersphinx",
    "sphinx.ext.autosectionlabel",
    "sphinx.ext.extlinks",
    "sphinx_copybutton",
    "sphinx_design",
]

templates_path = ["_templates"]

exclude_patterns = [
    "_build",
    ".archive",
    ".venv-docs",
    "ignore",
    "Thumbs.db",
    ".DS_Store",
]

source_suffix = {
    ".rst": "restructuredtext",
    ".md": "markdown",
    ".txt": "markdown",
}

root_doc = "index"

myst_enable_extensions = [
    "colon_fence",
    "deflist",
    "dollarmath",
    "html_image",
    "replacements",
    "smartquotes",
    "substitution",
]

myst_fence_as_directive = [
    "mermaid",
]

suppress_warnings = [
    "myst.xref_missing",
    "misc.highlighting_failure",
    "autosectionlabel.*",
]

linkcheck_ignore = [
    # Local emulator endpoints are examples, not public links for linkcheck to fetch.
    r"http://localhost:\d+",
    r"http://127\.0\.0\.1:\d+",
    r"https://127\.0\.0\.1:\d+",
]

extlinks = {
    "issue": ("https://github.com/jsanchezv/JSpeccy/issues/%s", "#%s"),
    "pr": ("https://github.com/jsanchezv/JSpeccy/pull/%s", "PR #%s"),
    "commit": ("https://github.com/jsanchezv/JSpeccy/commit/%s", "%s"),
}

html_theme = "sphinx_rtd_theme"

html_title = "JSpeccy Documentation"
html_short_title = "JSpeccy"
html_theme_options = {
    "repository_url": "https://github.com/jsanchezv/JSpeccy",
    "use_issue_tracker": True,
    "logo_only": False,
    "show_nav_level": 2,
    "collapse_navigation": False,
    "prev_next_buttons_location": "bottom",
    "style_external_links": True,
}

html_static_path = [
    "_static",
]

html_css_files = [
    "css/layout.css",
    "css/theme-overrides.css",
]

html_context = {
    "display_github": True,
    "github_user": "jsanchezv",
    "github_repo": "JSpeccy",
    "github_version": "mcp-support",
    "conf_py_path": "/docs/",
}

autosectionlabel_prefix_document = True

intersphinx_mapping = {
    "python": ("https://docs.python.org/3", None),
}

# Pin the client-side Mermaid renderer version for consistent SVG output and
# scaling in the browser without a Node
# fallback. Mermaid is rendered client-side by the sphinxcontrib-mermaid theme
# integration via a script the theme injects.
mermaid_version = "10.9.1"
