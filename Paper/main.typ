#import "template/template.typ": *
#import "@preview/wordometer:0.1.4": word-count, total-words
#import "@preview/hydra:0.5.1"
#import "@preview/lilaq:0.1.0" as lq
#import "@preview/fancy-units:0.1.1": num, unit, qty
#import "@preview/abbr:0.2.3": *
#import "@preview/muchpdf:0.1.1": muchpdf

#show: project.with(
  title: [Sailing Home - Expediting the Deorbit of Defunct Satellites in Low to Medium Earth Orbits using Solar Sail Technology],
  author: "Barnaby Seaman",
  number: "202010098",
  supervisor: "Dr J Feng",
  
  abstract: [Orbital debris poses a growing threat to operational spacecraft and future access to space. This paper investigates the use of solar sail technology as a fuel-free, scalable method for expediting the deorbit of defunct satellites in low to medium Earth orbits. A numerical integrator was developed to model long-term orbital decay under solar radiation pressure, atmospheric drag, Earth's oblateness, and third-body gravitational perturbations from the Moon and the Sun.
  
  Both passively stable and actively controlled solar sails were analysed across a range of area-to-mass ratios. The simulations reveal that while passively stable sails can induce periodic effects in the osculating orbital elements, a larger sail size is required to achieve effective deorbiting. In contrast, active control strategies reduce the required sail areas. 
  
  The effectiveness of the sail was benchmarked against traditional impulsive deorbiting strategies through $Delta v$ analyses. Findings suggest that impulsive strategies are more efficient in terms of $Delta v$ requirements, solar sails can accumulate greater $Delta v$ without the need for propellant. These results highlight the possibility of using a single sail-equipped servicing spacecraft to deorbit multiple defunct satellites per mission, allowing a sustainable approach to space debris removal.],
  
  words: total-words,
  
  acknowledgements: [
    
    I would like to express my deepest gratitude to Dr. Feng, whose guidance, feedback, and support were invaluable throughout the course of this research. Their insight and encouragement helped shape this work from beginning to end. 

    I'm extremely grateful for the committee and members of StrathSEDS for their support in helping me manage the society during the writing of this dissertation. In particular, I'd like to thank the committee - Roisin Brack, Jamie Mackenzie, Matthew Norrie, Kyle Periera, Alice Quinn, Daniel Stebbings, and Lauryn Waters - for their dedication and hard work throughout the year, the upcoming launches wouldn't be possible without them. 

    I'd also like to send an additional thank you to Lauryn for her patience and unwavering support throughout the year.

  ],
  
  date: datetime.today(),
  
  logo: "header.png",

  course: "MEng Aero-Mechanical Engineering",
)

#show: word-count.with(exclude: (heading.where(level: 1), figure.caption, raw, box))

#page(header: none, footer: none, [])

#include "chapters/intro.typ"

#include "chapters/litrev.typ"

#include "chapters/method.typ"

#include "chapters/results.typ"

#include "chapters/discussion.typ"

#include "chapters/related.typ"

#include "chapters/conclusion.typ"

#bibliography("ref.bib", style: "ieee",title: "References")

#pagebreak()

#let appendix(body) = {
  set heading(numbering: "1.1.1.", supplement: [Appendix],)
  counter(heading).update(0)
  body
}

#show: appendix

#show outline: set heading(outlined: true)
#outline(target: selector(heading.where(supplement: [Appendix])).after(<sourcecode>, inclusive: true), title: [Appendix]) <appendix>

#include "appendices/sourcecode.typ"