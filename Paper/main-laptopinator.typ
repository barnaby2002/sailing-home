#import "template/template.typ": *
#import "@preview/wordometer:0.1.4": word-count, total-words
#import "@preview/hydra:0.5.1"
#import "@preview/cetz-plot:0.1.0"


// Take a look at the file `template.typ` in the file panel
// to customize this template and discover how it works.
#show: project.with(
  title: "Expediting the De-orbit of Defunct Satellites in Low to Medium Earth Orbits using Solar Sail Technology",
  author: "Barnaby Seaman",
  number: "202010098",
  supervisor: "Dr J Feng",
  
  abstract: [
    TBD
  ],
  
  words: total-words,
  
  acknowledgements: [
    I'm extremely grateful for the committee and members of StrathSEDS for assisting me in the writing of this dissertation simultaneously with keeping a presidential role within the society. In addition, the members have assisted me with the construction of this paper using Typst. 

    I would like to express my deepest gratitude to my supervisor Dr. Feng for helping me keep on-track with project management as well as providing resources for learning the basics of orbital dynamics, outside the Engineering Dynamics module.

    I'd like to acknowledge the users on the Typst forum for assisting with the formatting and construction of this paper. Additionally ,I'd like to recognise Dr Stuart Grey for making a #LaTeX template available on Overleaf, on which this template is based on.
  ],
  
  date: datetime.today(),
  
  logo: "header.png",

  course: "MEng Aero-Mechanical Engineering",
)

#show: word-count

#include "chapters/intro.typ"

#include "chapters/litrev.typ"

#include "chapters/method.typ"

#include "chapters/results.typ"

#include "chapters/related.typ"

#bibliography("ref.bib", style: "ieee",title: "References")