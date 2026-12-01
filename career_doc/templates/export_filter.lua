-- Used by the export command in AGENTS.md section 12.
-- 1. Stops the export if a <placeholder> is still in the document. Without this check,
--    Pandoc can read a placeholder as an HTML tag and silently drop it.
--    It also stops on links and images without a full address, such as https:// or mailto:.
-- 2. Removes the front matter, which Pandoc would otherwise save in the file's properties.

local found = {}

local function check_raw(el)
  if el.format:match('html') and not el.text:match('^%s*<!%-%-') then
    found[#found + 1] = el.text
  end
end

local function check_text(el)
  if el.text:match('<%a') then found[#found + 1] = el.text .. ' ...' end
end

local function check_link(el)
  local target = el.target or el.src
  local lower = target:lower()
  if not target:match('^%a[%w+.-]*:/*[^/%s]') or target:match('<') or lower:find('%3c', 1, true) then
    found[#found + 1] = 'link to ' .. target
  end
end

function Pandoc(doc)
  doc:walk({ RawInline = check_raw, RawBlock = check_raw, Str = check_text,
    Code = check_text, CodeBlock = check_text, Link = check_link, Image = check_link })
  if #found > 0 then
    error('Export stopped. Fill in or remove: ' .. table.concat(found, ', '), 0)
  end
  doc.meta = pandoc.Meta({})
  return doc
end
