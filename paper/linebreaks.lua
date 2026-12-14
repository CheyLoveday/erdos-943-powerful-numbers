-- A render-only filter: allow line breaks within long immutable hex identifiers.
-- The Markdown and mathematics remain unchanged.
function Str(el)
  if not FORMAT:match('latex') then return nil end
  local s, pos, changed, out = el.text, 1, false, pandoc.List()
  while true do
    local a, b = string.find(s, '%x+', pos)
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
  end
  if changed then return out end
end
