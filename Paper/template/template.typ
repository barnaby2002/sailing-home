#import "@preview/hydra:0.5.1"
#import "../../dependancies.typ": LaTeX
#import "@preview/abbr:0.2.3": *
#import "@preview/wordometer:0.1.4": word-count, total-words
#import "@preview/fancy-units:0.1.1": num, unit, qty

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
  let earth = plus.circle
  let sun = dot.circle
  let moon = circle
  // Set the document's basic properties.
  set document(author: author, title: title)
  set page(
    margin: (inside: 40mm, outside: 25mm, top: 20mm, bottom: 20mm),
    number-align: right,
  )
  set text(font: "Nebula Sans", lang: "en", 12pt, weight: "medium")
  set heading(numbering: "1.1.")
  set math.equation(numbering: "(1)")
  show math.equation: set text(font: "Noto Sans Math")

  // Title Page Setup 
  set page(
    margin: (inside: 40mm, outside: 25mm, top: 40mm, bottom: 20mm),
    number-align: right,
  )

  // Title page.
  // The page can contain a logo if you pass one with `logo: "logo.png"`.
  v(-40mm)
  if logo != none {
    align(center, [#box(image(logo, width: 21cm))])
  }
  align(horizon, [
  #v(1fr)
  #align(center, text(24pt, weight: 700, upper(title)))
  #v(1fr)
  #align(center, text(18pt, weight: 700, upper(author)))
  #v(1fr)
  #align(center, text(16pt, emph([Supervisor: ] + supervisor)))
  #v(1fr)
  #align(center, box(width: 80%, text(16pt, emph([A thesis submitted in partial fulfilment of the requirements for the degree of ] + course + [.]))))
  #v(1fr)
  #align(center, text(16pt, [April 2025]))
  //#v(1fr)
  //#align(center, text(16pt, emph([Word Count: ] + words + h(10em))))
  ])

  let fill = luma(30%)

  set page(margin: (inside: 40mm, outside: 25mm, top: 20mm, bottom: 20mm),)

  config(style: it => text(it))

  pagebreak(to: "odd")

  // set page(numbering: "i", footer: context{text(fill: fill, [Student No. 202010098#h(1fr)#counter(page).display()])})

  // Abstract page.
  // set page(header:context{
  //       [#h(-3.5em) #box(image("image.png", height: 1.375em)) #h(1fr) #text(fill: fill, [Abstract])]
  //   },)
  set par(justify: true)

  counter(page).update(1)
  align(center, box(width: 100%, [
  #heading(
    outlined: false,
    numbering: none,
    text([Abstract]),
  )]))

  box(abstract)

  page(header: none, footer: none,[])

  // Acknowledgements
  // set page(header:context{
  //     [#h(-3.5em) #box(image("image.png", height: 1.375em)) #h(1fr) #text(fill: fill, [Acknowledgements])]
  // },)

  align(center, box(width: 100%, [
  #heading(
   numbering: none,
   outlined: false,
   text([Acknowledgements])
  )
  ]))
  box(acknowledgements)

  page(header: none, footer: none,[])

  set page(header:context{
        [#box(image("image.png", height: 1em)) #h(1fr) #text(fill: fill, hydra.hydra(1, skip-starting: false))]
  },)

  set page(numbering: "i", footer: context{text(fill: fill, [Student No. 202010098#h(1fr)#counter(page).display()])})
  counter(page).update(1)

  // Table of contents.
  outline(title: "Table of Contents", depth: 3, target: selector(heading).before(<appendix>, inclusive: false))
  outline(title: none, depth: 1, target: selector(heading).after(<appendix>, inclusive: true))

  pagebreak()

  add("RAAN", "Right Ascension of the Ascending Node")
  add("LEO", "Low Earth Orbit")
  add("SRP", "Solar Radiation Pressure")

  // Table of Figures
  outline(title: "Table of Figures", target: figure.where(kind: image))
  // Table of Tables
  outline(title: "Table of Tables", target: figure.where(kind: table))

  set heading(outlined: false)
  list(title: "Table of Abbreviations", columns: 1)
  set heading(outlined: true)

  heading(numbering: none, outlined: false, [Nomenclature])
  table(columns: (0.19fr,0.18fr,1fr), 
  rows: 1.35em, stroke: none, table.header([*Symbol*],[*Unit*],[*Description*]),

  [$a$], unit[km], [Semi-Major Axis],
  [$arrow(a)$],unit[km/s^2],[Satellite Acceleration Vector],
  [$A_c$], unit[m^2], [Cross Sectional Area normal to the atmosphere],
  [$A_gamma$], unit[m^2], [Cross-Sectional Area normal to Sun],
  [$A_s$], unit[m^2], [Sail Area],
  [$b$], unit[m], [Diagonal half-length of sail],
  [$B$], [-], [Non-Lambertian Coefficient],
  $c$, unit[m/s], [Speed of Light, $c=#qty[299792458][m/s]$],
  [$C$], [-], [Sun's Equation of Centre],
  [$C_D$], [-], [Drag Coefficient],
  [$e$], [-], [Eccentricity],
  [$E$], unit[#math.degree], [Eccentric Anomaly],
  $f$,unit[N],[Force applied to sailing surface],
  $f(q)$,[-],[Scalar Function for Solar Gravity Stability],
  [$G$], unit[N m^2 /kg^2], [Gravitational Constant, #num[6.6743e-11]],
  [$h$], unit[km^3/s], [Specific Angular Momentum],
  [$H$], unit[#math.degree], [Horizontal Parallax of the Moon],
  [$i$], unit[#math.degree], [Inclination],
  [$arrow(i)$], [-], [Unit Vector in the $x$-direction],
  [$arrow(j)$], [-], [Unit Vector in the $y$-direction],
  [$J_k$], [-], [$k$th Zonal Harmonic],
  [$arrow(k)$], [-], [Unit Vector in the $z$-direction],
  [$L$], unit[#math.degree], [Mean Longitude],
  [$m$], unit[kg], [Mass of body (satellite if not subscripted)],
  [$M$], unit[#math.degree], [Mean Anomaly],
  [$n$], unit[rad/s], [Mean Motion],
  [$P_k$], [-], [$k$th Legendre Polynomial],
  $P_(s r)$, unit[μPa], [Solar Radiation Pressure at Earth-distance],
  $p$, unit[kg m/s], [Scalar Momentum],
  [$arrow(p)$], unit[km/s^2], [Acceleration caused by perturbations],
  $q$,[-],[Scalar Variable for Solar Gravity Stability],
  [$arrow(r)$], unit[km], [Satellite Position Vector],
  [$R_earth$], unit[km], [Radius of the Earth],
  [$s$], [-], [Normalised Specular Reflectance],
  [$T$], [-], [Number of Julian Centuries since J2000.0],
  [$arrow(v)$], unit[km/s], [Satellite Velocity Vector],
  $W$,unit[W/m^2],[Radiative flux, power per unit area],
  [$arrow(y)$], [#unit[m],#unit[m/s]], [State Vector, $[r_x, r_y, r_z, v_x, v_y, v_z]^T$],
  [$alpha$], unit[#math.degree], [Angle of Incidence],
  [$chi_n$], unit[#math.degree], [Angular Radius of Earth from perspective of $a$],
  [$chi_(n sun)$], unit[#math.degree], [Angle between object $n$ and the Sun],
  [$delta$], unit[#math.degree], [Lunar Ecliptic Latitude],
  [$Delta v$], unit[m/s], [Delta-v, Change in Velocity],
  [$epsilon$], [-], [Emissivity],
  [$epsilon.alt$], unit[#math.degree], [Obliquity of the ecliptic],
  [$gamma$], unit[-], [Vernal Equinox],
  [$lambda$], unit[#math.degree], [Lunar Ecliptic Longitude],
  $Lambda_sun$,unit[W],[Luminosity of the Sun. $Lambda_sun = #qty[3.84e26][W]$],
  [$mu$], unit[km^3/s^2], [Gravitational Parameter for the Earth and satellite],
  [$mu_(a b)$], unit[km^3/s^2], [Gravitational Parameter for bodies $a$ and $b$],
  [$nu$], unit[#math.degree], [True Longitude],
  [$Omega$], unit[#math.degree], [#s[RAAN]],
  [$omega$], unit[#math.degree], [Arguement of Periapsis],
  [$arrow(omega)_earth$], unit[#math.degree/s], [Angular Velocity of Earth],
  [$phi.alt$], unit[#math.degree], [Latitude of satellite],
  $Phi$,unit[m^2/s^2],[Perturbation of the Gravitational Potential],
  [$rho$], [-], [Reflectance],
  [$theta$], unit[#math.degree], [True Anomaly],
  
)
v(-1em)
table(columns: 2, stroke: none, rows: 1.35em,
  table.cell(colspan: 2, [*Subscripts*]),
  [$f$],[Front],
  [$b$],[Back],
  [$dot.circle$],[Sun],
  [$plus.circle$],[Earth],
  [$circle$],[Moon],
  [$s$],[Satellite],
  [$gamma$],[#s[SRP]],
  [$rho$],[Atmospheric Drag],
  $J_2$,[$J_2$ Zonal Harmonic],
  $a\/b$, [$a$ relative to $b$],
  $n$, [Normal to the sail],
  $t$, [Tangent to the sail],
  [$x$],[$x$-component],
  [$y$],[$y$-component],
  [$z$],[$z$-component],
  [$0$], [Initial Value],
)
table(columns: 2, stroke: none, rows: 1.35em,
  table.cell(colspan: 2, [*Superscripts & Accents*]),
  [$T$],[Transpose],
  [$dot(space)$],[Time Derivative],
  $accent(space,dot.double)$, [Second Time Derivative],
)


  show figure.where(kind: table): it => {
    box(width: 100%, [
    #align(left, text(fill: fill, it.caption))
    #v(-0.5em)
    #it.body])
  }
  show figure.caption: set text(fill: fill)

  // Main body.
  set page(numbering: "1", header:context{
    [#box(image("image.png", height: 1em)) #h(1fr) #text(fill: fill, hydra.hydra(1, skip-starting: false))]
    },
    margin: (inside: 40mm, outside: 25mm, top: 20mm, bottom: 20mm),
    number-align: center,
  )
  pagebreak()
  counter(page).update(1)
  set par(justify: true)

  body
  
  // v(1fr)
  // align(center, box([This paper was written using #link("https://typst.app")[Typst], a modern, open-source alternative to #LaTeX, written in Rust.], width: 60%))
}