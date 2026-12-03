-- The Slides page (site/slides.qmd): a link to the PDF of every slide file
-- in slides/, in course order (week 2, 3, ..., the mid-term talk after week
-- 5, the final talk after week 11), and the newest one shown below the
-- list. Made at each build from the files present, so a week's slides
-- appear once its file exists.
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

function Div(el)
  if el.identifier ~= "slide-list" then return nil end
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
  local newest = "../slides/" .. found[#found] .. ".pdf"
  local embed = pandoc.RawBlock("html",
    '<p><a class="btn btn-primary paper-open" href="' .. newest .. '">Open or download ' .. label(found[#found]) .. '</a></p>' ..
    '<div class="paper-embed"><object data="' .. newest .. '" type="application/pdf" width="100%" height="100%">' ..
    '<p>This browser cannot show the PDF on the page. Use the link above to open it.</p></object></div>')
  return { pandoc.BulletList(items), embed }
end
