#import "@preview/modern-g7-32:0.2.0": appendixes, gost
#import "ASOIU.typ": titul
#import "gost-table.typ": table-continuation
#import "report-figures.typ": program-listing

#set document(
  title: [Бинарная классификация с использованием нейросети],
  author: "Масальский Антон Витальевич",
)
#set text(font: "Liberation Serif")

#titul(
  doc-type: [РАСЧЁТНО-ГРАФИЧЕСКАЯ РАБОТА],
  discipline: [по дисциплине «Машинное обучение»],
  work: [Бинарная классификация с использованием нейросети],
  topic: [Шифр работы От-2068998-43-ПИН-18-24 ПЗ],
)

#show: gost.with(hide-title: true)
#show: table-continuation.with(caption-at-edge: true)

#set raw(theme: none)
#set figure.caption(separator: " – ")

#outline()

#include "main.typ"

#show: appendixes

= Текст программы

*LR8.ipynb*

#let notebook = json("../LR8.ipynb")
#let code = (
  notebook.cells
    .filter(cell => cell.cell_type == "code")
    .map(cell => cell.source.join(""))
    .join("\n\n")
)
#program-listing(code)
