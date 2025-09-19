#import "@preview/hydra:0.5.1"
#import "latex-logo.typ": LaTeX
// The project function defines how your document looks.
// It takes your content and some metadata and formats it.
// Go ahead and customize it to your liking!
#let project(
  title: "",
  abstract: [],
  author: "",
  number: "",
  supervisor: "",
  words: [],
  acknowledgements: [],
  date: none,
  logo: none,
  course: [],
  body,
) = {
  // Set the document's basic properties.
  set document(author: author, title: title)
  set page(
    margin: (inside: 25mm, outside: 25mm, top: 40mm, bottom: 40mm),
    number-align: center,
  )
  set text(font: "Libertinus Serif", lang: "en")
  set heading(numbering: "1.1.")

  // Title page.
  // The page can contain a logo if you pass one with `logo: "logo.png"`.
  v(-40mm)
  if logo != none {
    align(center, image(logo, width: 125%))
  }
  v(1fr, weak: true)
  align(center, text(2em, weight: 700, title))
  v(2cm)
  align(center, text(1.1em, [Author: ] + author))
  v(1cm)
  align(center, text(1.1em, [Student Number: ] + str(number)))
  v(1cm)
  align(center, text(1.1em, [Supervisor: ] + supervisor))
  v(1cm)
  align(center, text(1.1em, [Word Count: ] + words))
  v(2cm)
  align(center, text(1.1em, [A thesis submitted in partial fulfilment of the requirements for the degree of \ ] + course))
  v(1fr)
  align(center, text(1.1em, date.display("[month repr:long] [year]")))


  set page(numbering: "i",  margin: (inside: 25mm, outside: 25mm, top: 40mm, bottom: 40mm),)
  
  pagebreak()

  // Abstract page.
  counter(page).update(1)
  align(center, box(width: 80%, [
  #v(1fr)
  #heading(
    outlined: false,
    numbering: none,
    text([Abstract]),
  )
  #abstract
  #v(1fr)
]))
  set page(header:context{
    align(right, hydra.hydra(1, skip-starting: false))
    line(length: 100%)},)
  pagebreak()

  // Acknowledgements

  align(center, box(width: 80%, [
  #heading(
   numbering: none,
   outlined: false,
   text([Acknowledgements])
  )
  #acknowledgements
  ]))
  pagebreak()

  // Table of contents.
  outline(title: "Table of Contents", depth: 3, indent: true)
  pagebreak()

  // Table of Figures
  outline(title: "List of Figures", target: figure.where(kind: image))
  pagebreak()

  // Table of Tables
  outline(title: "List of Tables", target: figure.where(kind: table))

  // Main body.
  set page(numbering: "1", header:context{
    align(right, hydra.hydra(1, skip-starting: false))
    line(length: 100%)},
    margin: (inside: 25mm, outside: 25mm, top: 40mm, bottom: 40mm),
    number-align: center,
  )
  pagebreak()
  counter(page).update(1)
  set par(justify: true)

  body
  
  v(1fr)
  align(center, box([This paper was written using #link("https://typst.app")[Typst], a modern, open-source alternative to #LaTeX, written in Rust.], width: 60%))
}