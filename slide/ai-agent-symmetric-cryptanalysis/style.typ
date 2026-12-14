// 坐标单位为 pt。文字的 y 是行中心；图形的 x、y 是左上角。
// 每个可见对象同时写入 metadata，供 PowerPoint 导出使用。
#let navy = "0B2535"
#let ink = "112E40"
#let muted = "526B77"
#let teal = "006F68"
#let mint = "63E2BF"
#let amber = "FFB16C"
#let rust = "AC4C25"
#let paper = "FAFCFB"
#let white = "FFFFFF"
#let dim = "B5CFD6"
#let rule = "CADADC"
#let dark-rule = "345463"
#let sans = "Source Han Sans"
#let digits = "Arial"
#let mono = "Consolas"
#let presenter = sys.inputs.at("notes", default: "false") == "true"

#let tile(x, y, w, h, color) = {
  metadata((kind: "rect", x: x, y: y, w: w, h: h, color: color))
  place(top + left, dx: x * 1pt, dy: y * 1pt,
    rect(width: w * 1pt, height: h * 1pt, fill: rgb(color), stroke: none))
}

#let txt(x, y, size, s, color: ink, bold: false, font: sans, url: none) = context {
  let body = text(font: font, size: size * 1pt, fill: rgb(color),
    weight: if bold { "bold" } else { "regular" }, s)
  let bounds = measure(body)
  metadata((
    kind: "text", x: x, y: y, w: bounds.width.pt(), s: s, size: size,
    color: color, bold: bold, font: font, url: url,
  ))
  place(top + left, dx: x * 1pt, dy: y * 1pt - bounds.height / 2,
    if url == none { body } else { link(url, body) })
}

#let title = txt.with(bold: true)
#let slide(n, section, time, notes, dark: false, body) = {
  if n > 1 { pagebreak() }
  let bg = if dark { navy } else { paper }
  let accent = if dark { mint } else { teal }
  metadata((kind: "slide", bg: bg, time: time, notes: notes))
  place(top + left, rect(width: 960pt, height: 540pt, stroke: none, fill: rgb(bg)))
  for (i, c) in (if dark { (dark-rule, mint, amber) } else { ("92BCBA", teal, rust) }).enumerate() {
    tile(52 + i * 12, 35, 8, 8, c)
  }
  title(97, 39, 14, section, color: accent)
  if n == 1 {
    txt(758, 39, 14, "资料截至 2026.12.13", color: dim)
  } else {
    txt(850, 39, 15, "0" + str(n) + " / 05", font: mono, color: if dark { dim } else { muted })
  }
  body
  if presenter {
    place(top + left, dx: 960pt, block(width: 480pt, height: 540pt, inset: 32pt)[
      #text(size: 21pt, fill: rgb(teal), weight: "bold")[#time]
      #v(12pt)
      #set par(leading: .55em, spacing: 1em)
      #set text(size: 17pt, fill: rgb(ink))
      #for paragraph in notes.split("\n") {
        par(paragraph)
      }
    ])
  }
}

#let sources(..refs, dark: false) = {
  tile(52, 486, 856, .8, if dark { dark-rule } else { rule })
  let color = if dark { dim } else { muted }
  txt(52, 509, 12, "出处", color: color)
  for (x, label, url) in refs.pos() {
    txt(x, 509, 12, label, color: color, url: url)
  }
}

// 封面的像素问号与正文图表沿用同一种方格。
#let question-mark() = {
  let glyph = (
    "001111100", "011111110", "110000011", "110000011",
    "000000111", "000011110", "000111000", "000110000",
    "000110000", "000000000", "000220000", "000220000",
  )
  let shades = ("173949", "1D4251", "25535F", "2B656D", "347B7D")
  for r in range(12) {
    for c in range(17) {
      let i = calc.rem(17 * r * r + 7 * c * c + 3 * r * c + 13 * c + 11 * r, 23)
      let bit = if 4 <= c and c < 13 { glyph.at(r).at(c - 4) } else { "0" }
      let side = if bit != "0" { 13 } else if i < 14 { 5 } else { 9 }
      let color = if bit == "1" { mint } else if bit == "2" { amber } else { shades.at(calc.rem(i, 5)) }
      tile(641 + 16 * c - side / 2, 105 + 16 * r - side / 2, side, side, color)
    }
  }
}
