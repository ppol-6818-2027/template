-- The minisite's PDF pages, made at each build from the files present, so a
-- document appears once its file exists (the course adds each week's slide
-- file as the week opens, and each paper in its week).
--
--   ::: {#slide-list}       (site/slides.qmd) a link to the PDF of every
--   :::                     slide file in slides/, in course order (week 2,
--                           3, ..., the mid-term talk after week 5, the final
--                           talk after week 11), and the newest one shown
--   ::: {.paper src="papers/midterm"}
--   :::                     (site/report.qmd, site/paper.qmd) the paper's
--                           PDF, or a line saying it is still to come
--
-- Each PDF is shown under a link that opens it; phones show only the link,
-- because their browsers handle an embedded PDF badly.

local function exists(rel)
  local f = io.open(pandoc.path.join({ quarto.project.directory, rel }))
  if f then f:close() return true end
  return false
end

local function embed(pdf, label)
  return pandoc.RawBlock("html",
    '<p><a class="btn btn-primary paper-open" href="' .. pdf .. '">Open or download ' .. label .. '</a></p>' ..
    '<div class="paper-embed"><object data="' .. pdf .. '" type="application/pdf" width="100%" height="100%">' ..
    '<p>This browser cannot show the PDF on the page. Use the link above to open it.</p></object></div>')
end

local function order(stem)
  local w = stem:match("^week%-(%d+)$")
  if w then return tonumber(w) end
  if stem == "midterm-talk" then return 6 end
  if stem == "final-talk" then return 12 end
  return nil
end

local function label(stem)
  local w = stem:match("^week%-(%d+)$")
  if w then return "Week " .. tonumber(w) end
  if stem == "midterm-talk" then return "Mid-term talk" end
  if stem == "final-talk" then return "Final talk" end
end

local function slide_list()
  local dir = pandoc.path.join({ quarto.project.directory, "slides" })
  local ok, files = pcall(pandoc.system.list_directory, dir)
  local found = {}
  if ok then
    for _, f in ipairs(files) do
      local stem = f:match("^(.-)%.qmd$")
      if stem and order(stem) then table.insert(found, stem) end
    end
  end
  table.sort(found, function(a, b) return order(a) < order(b) end)
  if #found == 0 then
    return pandoc.Para({ pandoc.Str("No slides yet.") })
  end
  local items = {}
  for _, stem in ipairs(found) do
    table.insert(items, { pandoc.Plain({ pandoc.Link(label(stem), "../slides/" .. stem .. ".pdf") }) })
  end
  return { pandoc.BulletList(items), embed("../slides/" .. found[#found] .. ".pdf", label(found[#found])) }
end

function Div(el)
  if el.identifier == "slide-list" then return slide_list() end
  if el.classes:includes("paper") then
    local src = el.attributes.src
    if exists(src .. ".qmd") then return embed("../" .. src .. ".pdf", "the PDF") end
    return pandoc.Para(pandoc.Inlines("Not here yet: the course adds " .. src .. ".qmd to your repository in the week you start writing it."))
  end
  return nil
end
