-- Filters that prepare the report for pandoc's Typst writer.
--
-- 1. Centered HTML blocks/paragraphs (<div align="center">, <p align="center">)
--    become Typst alignment blocks.
-- 2. Links to other report files (.md) lose the link and keep their text: the
--    PDF is a single document.
-- 3. Column widths are derived from the content (pandoc's dash counts leave
--    columns too narrow or too wide), so long text wraps instead of overflowing.
-- 4. Tables whose rows could never fit on a page are rendered record by record.

local function is_centered(e)
  return e.attributes and e.attributes.align == 'center'
end

local function raw_typst(s)
  return pandoc.RawBlock('typst', s)
end

function Div(e)
  if is_centered(e) then
    return { raw_typst('#align(center)['), e, raw_typst(']') }
  end
end

function Para(e)
  if is_centered(e) then
    return { raw_typst('#align(center)['), e, raw_typst(']') }
  end
end

function Link(e)
  local target = e.target or ''
  if target:match('%.md') or target:match('^#') then
    return e.content
  end
end

local function cell_length(cell)
  local n = 0
  for _, block in ipairs(cell.contents) do
    -- An image counts as a fair amount of text so its column keeps a usable width.
    local images = 0
    block:walk({ Image = function() images = images + 1 end })
    local len = #pandoc.utils.stringify(block) + 30 * images
    if len > n then n = len end
  end
  return n
end

function Table(e)
  local has_width = false
  -- A colspec is { alignment, width }; the width is a fraction or ColWidthDefault.
  for _, w in ipairs(e.colspecs) do
    if w[2] ~= pandoc.ColWidthDefault then has_width = true end
  end

  local ncols = #e.colspecs
  local maxima = {}
  for i = 1, ncols do maxima[i] = 1 end
  local rows = {}
  for _, row in ipairs(e.head.rows) do rows[#rows + 1] = row end
  for _, body in ipairs(e.bodies) do
    for _, row in ipairs(body.head) do rows[#rows + 1] = row end
    for _, row in ipairs(body.body) do rows[#rows + 1] = row end
  end
  for _, row in ipairs(rows) do
    for i, cell in ipairs(row.cells) do
      local len = cell_length(cell)
      if len > maxima[i] then maxima[i] = len end
    end
  end

  local longest = 0
  for i = 1, ncols do if maxima[i] > longest then longest = maxima[i] end end

  -- Two or three-column tables with long texts (Student Outcome) stay tables:
  -- a wide text column makes every row fit on a page, so the table breaks by rows.
  if longest > 2000 and ncols <= 3 then
    local spec = {}
    for i = 1, ncols do
      spec[i] = { e.colspecs[i][1], i == 1 and 0.22 or (0.78 / (ncols - 1)) }
    end
    e.colspecs = spec
    return e
  end

  -- A table row cannot be split across pages, so tables with very long cells
  -- (interview scripts) are rendered record by record: the first column as a
  -- caption and the remaining cells as paragraphs under their column name.
  local long_rows = 0
  for i, row in ipairs(rows) do
    if i > #e.head.rows then
      for _, cell in ipairs(row.cells) do if cell_length(cell) > 300 then long_rows = long_rows + 1 break end end
    end
  end
  if longest > 4700 and long_rows >= math.max(1, (#rows - #e.head.rows) / 2) then
    local out = {}
    local header = {}
    if e.head.rows[1] then
      for i, cell in ipairs(e.head.rows[1].cells) do header[i] = pandoc.utils.stringify(cell) end
    end
    for r, row in ipairs(rows) do
      if r > #e.head.rows then
        local title = pandoc.utils.stringify(row.cells[1])
        local fits = true
        for i = 2, ncols do if cell_length(row.cells[i]) > 6000 then fits = false end end
        if fits and ncols > 2 then
          -- One table per record: a row per remaining column, short enough to
          -- move to the next page as a whole.
          local lines = { '| | |', '| :--- | :--- |' }
          for i = 2, ncols do
            local value = pandoc.utils.stringify(row.cells[i]):gsub('|', '\\|'):gsub('\n', ' ')
            lines[#lines + 1] = '| **' .. (header[i] or ('Columna ' .. i)):gsub('|', '\\|') .. '** | ' .. value .. ' |'
          end
          out[#out + 1] = pandoc.Para({ pandoc.Strong({ pandoc.Str(title) }) })
          for _, block in ipairs(pandoc.read(table.concat(lines, '\n'), 'markdown').blocks) do out[#out + 1] = block end
          out[#out + 1] = pandoc.Para({})
        else
          for i = 2, ncols do
            local who = header[i] and header[i] ~= '' and header[i] ~= 'Columna ' .. i
            local caption = who and (title .. ' — ' .. header[i]) or title
            out[#out + 1] = pandoc.Para({ pandoc.Strong({ pandoc.Str(caption) }) })
            -- Line breaks inside the cell (<br>) become paragraph breaks so the
            -- text can flow across pages.
            for _, block in ipairs(row.cells[i].contents) do
              if block.t == 'Para' or block.t == 'Plain' then
                local current = {}
                for _, inline in ipairs(block.content) do
                  if inline.t == 'LineBreak' then
                    if #current > 0 then out[#out + 1] = pandoc.Para(current) end
                    current = {}
                  else
                    current[#current + 1] = inline
                  end
                end
                if #current > 0 then out[#out + 1] = pandoc.Para(current) end
              else
                out[#out + 1] = block
              end
            end
            out[#out + 1] = pandoc.Para({})
          end
        end
      end
    end
    return out
  end

  -- Content-based widths: short columns (ids, dates) stay narrow; a text column
  -- may take most of the width but never all of it.
  local weights, total = {}, 0
  for i = 1, ncols do
    local w = math.min(math.max(maxima[i], 6), 110) ^ 0.9
    weights[i] = w
    total = total + w
  end
  -- Columns holding dates, ids or short labels keep enough room to read them.
  for pass = 1, 2 do
    for i = 1, ncols do
      if maxima[i] >= 6 and weights[i] / total < 0.1 then
        local deficit = 0.1 * total - weights[i]
        weights[i] = weights[i] + deficit
        total = total + deficit
      end
    end
  end
  for i = 1, ncols do
    e.colspecs[i] = { e.colspecs[i][1], weights[i] / total }
  end
  return e
end
