#import "@preview/curryst:0.6.0": rule, prooftree

#set page("us-letter", flipped: true, numbering: none, footer: none, fill: black, margin: 0.5in)
#set text(lang: "en", size: 25pt, font: "Urbanist", white)

#align(center)[
  #text(size: 30pt)[
    = #upper[#text(weight: "black", tracking: 2.5pt)[In this house, we believe:]]
  ]
]

#let mtack = math.op(sym.tack, limits: false)
#show math.equation.where(block: true): set par(leading: 1.25em)

#let c1 = rgb("#f66d22")
#let c2 = rgb("#f5e724")
#let c3 = rgb("#5dccfe")
#let c4 = rgb("#85b30e")
#let c5 = rgb("#ef1c25")
#let c6 = rgb("#d319a3")

#show math.equation: set text(weight: 600)

#grid(
  align: (center + horizon, right + horizon),
  columns: (1fr, auto),
  rows: 15%,
  text(fill: c1, prooftree(
    rule(
      $x : sigma in Gamma$,
      $Gamma mtack_D x : sigma$
    ),
    stroke: c1
  )),
  text(fill: c1, $mono("[Var]")$),
  text(fill: c2, prooftree(
    rule(
      $Gamma mtack_D e_0 : tau -> tau'$,
      $Gamma mtack_D e_1 : tau$,
      $Gamma mtack_D e_0 space e_1 : tau'$
    ),
    stroke: c2
  )),
  text(fill: c2, $mono("[App]")$),
  text(fill: c3, prooftree(
    rule(
      $Gamma, x : tau mtack_D e : tau'$,
      $Gamma mtack_D lambda x space . space e : tau -> tau'$
    ),
    stroke: c3
  )),
  text(fill: c3, $mono("[Abs]")$),
  text(fill: c4, prooftree(
    rule(
      $Gamma mtack_D e_0 : sigma$,
      $Gamma, x : sigma mtack_D e_1 : tau$,
      $Gamma mtack_D mono("let") x = e_0 mono("in") e_1 : tau$
    ),
    stroke: c4
  )),
  text(fill: c4, $mono("[Let]")$),
  text(fill: c5, prooftree(
    rule(
      $Gamma mtack_D e : sigma'$,
      $sigma' #sym.subset.sq.eq sigma$,
      $Gamma mtack_D e : sigma$
    ),
    stroke: c5
  )),
  text(fill: c5, $mono("[Inst]")$),
  text(fill: c6, prooftree(
    rule(
      $Gamma mtack_D e : sigma$,
      $alpha in.not "free"(Gamma)$,
      $Gamma mtack_D e : forall alpha space . space sigma$
    ),
    stroke: c6
  )),
  text(fill: c6, $mono("[Gen]")$)
)
