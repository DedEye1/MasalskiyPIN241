#let tree-icons = (
  folder: "<path fill='#e7a52f' d='M1 4h6l2 2h10v10H1z'/><path fill='#ffd060' d='M2 7h17l-2 9H1z'/>",
  file: "<path fill='#e5e3ef' d='M4 1h8l4 4v14H4z'/><path fill='#bcbbd0' d='M12 1v5h4z'/><path stroke='#a6a4bb' d='M6 9h8m-8 3h8m-8 3h6'/>",
  python: "<path fill='#46a875' d='M6 2h7a4 4 0 0 1 4 4v3h-7v2H4a3 3 0 0 1-3-3V7a3 3 0 0 1 3-3h2z'/><path fill='#80c69f' d='M14 18H7a4 4 0 0 1-4-4v-3h7V9h6a3 3 0 0 1 3 3v1a3 3 0 0 1-3 3h-2z'/><circle cx='12' cy='5' r='0.8' fill='white'/><circle cx='8' cy='15' r='0.8' fill='white'/>",
)

#let tree-row(prefix, name, icon) = {
  set text(font: "DejaVu Sans Mono", size: 10pt)
  box(prefix)
  box(baseline: 1.5pt, image(
    bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20 20'>" + tree-icons.at(icon) + "</svg>"),
    format: "svg",
    width: 10.5pt,
  ))
  h(5pt)
  name
}

#let tree-rows(nodes, prefix: "") = {
  let rows = ()
  for (index, node) in nodes.enumerate() {
    let last = index == nodes.len() - 1
    let branch = prefix + if last { "└── " } else { "├── " }
    if type(node) == str {
      let icon = if node.ends-with(".py") { "python" } else { "file" }
      rows.push(tree-row(branch, node, icon))
    } else {
      let (name, children) = node
      let indent = prefix + if last { "    " } else { "│   " }
      rows.push(tree-row(branch, name + "/", "folder"))
      rows += tree-rows(children, prefix: indent)
    }
  }
  rows
}

#let project(root, nodes) = figure(
  block(
    width: 100mm,
    fill: rgb("#f5f6f7"),
    inset: (x: 11pt, y: 8pt),
    radius: 3pt,
    breakable: false,
    align(left, stack(spacing: 0pt, tree-row("", root + "/", "folder"), ..tree-rows(nodes))),
  ),
  kind: image,
  caption: [Схема проекта],
)

#let program-listing(source) = block(
  fill: luma(248),
  stroke: 0.5pt + luma(180),
  inset: 8pt,
  width: 100%,
  radius: 3pt,
  breakable: true,
)[
  #set text(font: ("DejaVu Sans Mono", "Liberation Mono"), size: 8.5pt)
  #set par(justify: false, first-line-indent: 0pt)
  #show raw.line: it => text(it.text)
  #raw(source, block: true, theme: none)
]
