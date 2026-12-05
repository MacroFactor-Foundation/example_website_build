-- Adds a strip to the top of each page saying where that page would live in
-- the real build. Set `platform:` in a page's front matter:
--   wordpress (default) | quarto | none
local copy = {
  wordpress = {
    label = "WordPress page",
    text  = "In the live site this page is built and edited in WordPress."
  },
  quarto = {
    label = "Quarto subdomain",
    text  = "In the live site this is a separate Quarto site, built from its GitHub repo and hosted on GitHub Pages."
  }
}

function Pandoc(doc)
  local p = "wordpress"
  if doc.meta.platform then p = pandoc.utils.stringify(doc.meta.platform) end
  local c = copy[p]
  if not c then return doc end
  local banner = pandoc.Div(
    { pandoc.Plain({
        pandoc.Span({ pandoc.Str(c.label) }, { class = "mf-platform-label" }),
        pandoc.Span(pandoc.utils.blocks_to_inlines(pandoc.read(c.text, "markdown").blocks),
                    { class = "mf-platform-text" })
    }) },
    { class = "mf-platform " .. p }
  )
  table.insert(doc.blocks, 1, banner)
  return doc
end
