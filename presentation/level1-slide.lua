-- Level-1 (section) slides use the "slide" transition; everything else uses
-- the deck default set in _quarto.yml (fade). A slide that sets its own
-- transition attribute is left alone.
function Header(el)
  if el.level == 1 and el.attributes["transition"] == nil then
    el.attributes["transition"] = "slide"
  end
  return el
end
