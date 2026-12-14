-- A render-only filter: allow line breaks within long immutable hex identifiers.
-- Use the math font for Lamport-style step labels in LaTeX.
function Str(el)
  if not FORMAT:match('latex') then return nil end
  local s, pos, changed, out = el.text, 1, false, pandoc.List()
  while true do
    local a, b = string.find(s, '%x+', pos)
    local left, right, level = string.find(s, '⟨(%d+)⟩', pos)
    if left and (not a or left < a) then
      if left > pos then out:insert(pandoc.Str(s:sub(pos, left-1))) end
      out:insert(pandoc.RawInline('latex', '\\texorpdfstring{\\ensuremath{\\langle ' .. level .. '\\rangle}}{[' .. level .. ']}'))
      changed = true
      pos = right+1
      goto next_token
    end
    if not a then
      if pos <= #s then out:insert(pandoc.Str(s:sub(pos))) end
      break
    end
    if a > pos then out:insert(pandoc.Str(s:sub(pos, a-1))) end
    local run = s:sub(a,b)
    if #run >= 32 then
      local chunks = {}
      for j=1,#run,8 do chunks[#chunks+1] = run:sub(j,j+7) end
      out:insert(pandoc.RawInline('latex', '\\texttt{' .. table.concat(chunks,'\\allowbreak{}') .. '}'))
      changed = true
    else
      out:insert(pandoc.Str(run))
    end
    pos = b+1
    ::next_token::
  end
  if changed then return out end
end

function Code(el)
  if not FORMAT:match('latex') or not el.text:match('^%x+$') or #el.text < 32 then return nil end
  local chunks = {}
  for i=1,#el.text,8 do chunks[#chunks+1] = el.text:sub(i,i+7) end
  return pandoc.RawInline('latex', '\\texttt{' .. table.concat(chunks,'\\allowbreak{}') .. '}')
end

function Header(el)
  if FORMAT:match('latex') and el.level == 1 and el.identifier == 'references' then
    return { pandoc.RawBlock('latex', '\\clearpage'), el }
  end
end
