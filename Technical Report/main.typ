#import "@preview/wordometer:0.1.4": total-words, word-count
#import "@preview/fancy-units:0.1.0": fancy-units-configure, unit, qty, num
#import "@preview/cetz:0.3.4"
#import "@preview/cetz-plot:0.1.1"
#import "../dependancies.typ": nomenclature, LaTeX
#import "@preview/abbr:0.2.3"
#set page("a4",)
#set text(font: "Arial", 12pt)
#set heading(numbering: "1.1.")

#set page(
  header: align(center, box(image("header.png", width: 120%), height: 4cm)),
  margin: (top: 5.5cm),
  footer: [#text(fill: luma(25%),weight: "extralight", style: "italic", [Student No: 202010098#h(1fr)#context(counter(page).display("i"))])],
  numbering: "i"
  
)
#show figure.caption: set text(fill: luma(30%))
#show figure.where(kind: table): it => {
  box[
  #align(left, it.caption)
  #v(-0.5em)
  #it.body
  ]
}
#show box: set block(breakable: true)

#fancy-units-configure(
  per-mode: "power",
  uncertainty-mode: "plus-minus"
)

#set text(lang: "gb")
#set par(justify: true)
#set heading(numbering: "1.1.")
//#set figure(placement: top)
#set math.equation(numbering: "(1)")

#show: word-count.with(exclude: (heading.where(level: 1), box, figure.caption, table,))

#let today =  datetime.today()

#let day-suffix(day) = {
  if (day == 1) or (day == 21) or (day == 31) { "st" }
  else if (day == 2) or (day == 22) { "nd" }
  else if (day == 3) or (day == 23) { "rd" }
  else { "th" }
}

#let suffix = day-suffix(today.day())

#let sun = math.dot.circle
#let earth = math.plus.circle
#let moon = math.circle

#v(-1cm)

#table(columns: 2, stroke: 0pt,
[Class Code: ],[ME420],
[Class Title: ],[Individual Project (Aerospace)],
[Project Title:],[Sailing Home: Expediting the De-Orbit of Defunct Satellites in Low to Medium Earth Orbits using Solar Sail Technology],
[Student Name:],[Barnaby Seaman],
[Reg number:],[202010098],
[Supervisor:],[Dr. Jinglang Feng],
[Submission Date:],[#today.display("[day]" + suffix + " [month repr:long] [year]")],
//[Word Count:],[#total-words/2500],
//[Figure Count:],[#context counter(figure.where(kind: image)).final().at(0)/12]
)

#word-count(exclude: heading, total=>[
#heading(numbering: none, [Abstract /*(#total.words/200)*/])

Given the high number of defunct spacecraft and hazardous pieces of debris in Earth orbit, as well as the risks they pose to current operational spacecraft, human habitaition in orbit, and future access to space, it is clear that an effort is required to reduce the risk of collisions, and reduce the amount of debris. This paper will investigate the use of a solar sail to expedite the natural decay of the orbit of debris objects using a numerical integrator model. The model is based on the two-body problem, and simulates the effects of solar radiation pressure, atmospheric drag, solar and lunar gravity, and the $J_2$ zonal harmonic. Objects from #num[200] to #qty[800][kg] are studied in this paper, and a larger mass range shall be studied in future.

The results from simulations show that the addition of a solar sail induces a quasi-periodicity to its osculating orbital elements, and that, while a sail is sufficient to deorbit debris, a large size would be required.

])
#set page(
  header: align(left, [#image("header2.png", width: 54%)]),
  margin: 2.5cm,
)

#outline()

#abbr.config(style: it => {text(weight: 550, it)})

#heading(numbering: none, [Nomenclature])
#table(columns: 3, stroke: none, table.header([*Symbol*],[*Unit*],[*Description*]),
  [$h$],[#unit[km^3/s]],[Specific Angular Momentum],
  [$e$],[-],[Eccentricity],
  $i$,unit[#math.degree],[Inclination],
  [$Omega$],unit[#math.degree],[Right Ascension of the Ascending Node],
  [$omega$],unit[#math.degree],[Arguement of Periapsis],
  [$theta$],unit[#math.degree],[True Anomaly],
  [$M$], unit[#math.degree], [Mean Anomaly],
  [$E$], unit[#math.degree], [Eccentric Anomaly],
  [$n$], unit[rad/s], [Mean Motion],
  [$a$], unit[km], [Semi-Major Axis],
  [$L$], unit[#math.degree], [Mean Longitude],
  [$rho$], [-], [Reflectance],
  [$s$], [-], [Normalised Specular Reflectance],
  [$B$], [-], [Non-Lambertian Coefficient],
  [$epsilon$], [-], [Emissivity],
  [$A_s$], unit[m^2], [Sail Area],
  [$A_c$], unit[m^2] , [Cross Sectional Area],
  [$epsilon.alt$],unit[#math.degree], [Obliquity of the ecliptic],
  [$m$], unit[kg], [Mass of body (satellite if not subscripted)],
  [$G$],unit[N m^2 /kg^2],[Gravitational Constant, #num[6.6743e-11]],
  [$mu_(a b)$], unit[km^3/s^2], [Gravitational Parameter for bodies $a$ and $b$],
  [$mu$], unit[km^3/s^2], [Gravitational Parameter for the Earth and satellite],
  [$C_D$], [-], [Drag Coefficient],
  [$A_(c s)$], unit[m^2], [Cross-Sectional Area],
  [$alpha$], unit[#math.degree], [Angle of Incidence],
  [$b$], unit[m], [Diagonal half-length of sail], 
  [$arrow(y)$],[-],[State Vector],
  [$arrow(r)$],unit[km],[Satellite Position Vector],
  [$arrow(r)_x$],unit[km],[$x$-component of $arrow(r)$],
  [$arrow(r)_y$],unit[km],[$y$-component of $arrow(r)$],
  [$arrow(r)_z$],unit[km],[$z$-component of $arrow(r)$],
  [$arrow(v)$],unit[km/s],[Satellite Velocity Vector],
  [$arrow(a)$],unit[km/s^2],[Satellite Acceleration Vector],
  [$arrow(p)$],unit[km/s^2],[Acceleration caused by perturbations],
  [$lambda$],unit[#math.degree], [Lunar Ecliptic Longitude],
  [$delta$],unit[#math.degree], [Lunar Ecliptic Latitude],
  [$J_k$], [-], [$k$th Zonal Harmonic],
  [$P_k$], [-], [$k$th Legendre Polynomial],
  [$R_earth$], unit[km], [Radius of the Earth],
  $phi.alt$,unit[#math.degree],[Latitude of satellite],
  [$H$],unit[#math.degree],[Horizontal Parallax of the Moon],
  [$T$], [-], [Number of Julian Centuries since J2000.0],
  [$C$], [-], [Sun's Equation of Centre],
  [$nu$],unit[#math.degree],[True Longitude],
  [$arrow(i)$],[-],[Unit Vector in the $x$-direction],
  [$arrow(j)$],[-],[Unit Vector in the $y$-direction],
  [$arrow(k)$],[-],[Unit Vector in the $z$-direction],
  [$arrow(omega)_earth$],unit[#math.degree/s],[Angular Velocity of Earth],
)
#table(columns: 2, stroke: none, 
  [*Subscripts*],[],
  [$f$],[Front],
  [$b$],[Back],
  [$dot.circle$],[Sun],
  [$plus.circle$],[Earth],
  [$circle$],[Moon],
  [$s$],[Satellite],
  [$gamma$],table.cell(colspan: 1, [Solar Radiation Pressure]),
  [$rho$],table.cell(colspan: 1, [Atmospheric Drag]),
  $a\/b$, table.cell(colspan: 1, [$a$ relative to $b$]),
  $n$, table.cell(colspan: 1, [Normal to the sail]),
  $t$, table.cell(colspan: 1, [Tangent to the sail]),

)


#set page(footer: [#text(fill: luma(25%),weight: "extralight", style: "italic", [Student No: 202010098#h(1fr)#context(counter(page).display("1"))])], numbering: "1")
#counter(page).update(1)

= Introduction

Since the first man-made object was placed in orbit in 1957 @Sputnik1, the number of uncontrolled objects in Earth orbit has increased substantially @SpaceForce2025, especially since the first launch of the Starlink constellation in 2020. Orbital debris poses a significant risk to operational satellites, inhabited space stations, and future launch capability with the onset of Kessler Syndrome @KesslerSyndrome. @tracked shows the number of tracked objects in Low Earth Orbit from 1957 to 2025.

In this paper, the effectiveness of attaching a solar sail to orbital debris shall be analysed as a means of expediting the objects deorbit. Objects from #num[100] to #qty[5000][kg] shall be studied, however, only objects up to #qty[1000][kg] are presented.


#figure(
  cetz.canvas({
    import cetz-plot: plot

    let debris = csv("data/debris.csv")
    let debris = debris.map(row => (float(row.at(0)), float(row.at(1))))
    let payloads = csv("data/payloads.csv")
    let payloads = payloads.map(row => (float(row.at(0)), float(row.at(1))))
    let bodies = csv("data/rocketbodies.csv")
    let bodies = bodies.map(row => (float(row.at(0)), float(row.at(1))))

    // Create arrays for running totals
    let debris_running = ()
    let payloads_running = ()
    let bodies_running = ()
    let total_running = ()
    
    // Calculate running totals
    let debris_total = 0
    let payloads_total = 0
    let bodies_total = 0
    
    // Get all unique years
    let all_years = ()
    for (year, _) in debris { if not all_years.contains(year) { all_years.push(year) } }
    for (year, _) in payloads { if not all_years.contains(year) { all_years.push(year) } }
    for (year, _) in bodies { if not all_years.contains(year) { all_years.push(year) } }
    all_years = all_years.sorted()
    
    // For each year, sum the counts for that year and add to running total
    for year in all_years {
      let debris_year_total = 0
      let payloads_year_total = 0
      let bodies_year_total = 0
      
      for (y, count) in debris {
        if y == year {
          debris_year_total += count
        }
      }
      
      for (y, count) in payloads {
        if y == year {
          payloads_year_total += count
        }
      }
      
      for (y, count) in bodies {
        if y == year {
          bodies_year_total += count
        }
      }
      
      debris_total += debris_year_total
      payloads_total += payloads_year_total
      bodies_total += bodies_year_total
      
      debris_running.push((year, debris_total))
      payloads_running.push((year, payloads_total))
      bodies_running.push((year, bodies_total))
      total_running.push((year, debris_total + payloads_total + bodies_total))
    }
    
    
    // Create a custom plot with annotations for both axes
    plot.plot(
      size: (12,5),
      x-label: [Year],
      y-label: [Objects],
      //title: [Solar Sail Effect on Orbit Parameters],
      y-max: 30000,
      y-min: 0,
      x-max: 2025,
      x-min: 1955,
      y-tick-step: 5000,
      x-tick-step: 10,
      {
        // Plot the raw data from each dataset
        plot.add(debris, 
          label: "Debris",
          style: (stroke: gradient.linear(..color.map.icefire).sample(25%), thickness: 1pt)
        )
        plot.add(payloads, 
          label: "Payloads",
          style: (stroke: gradient.linear(..color.map.icefire).sample(50%), thickness: 1pt)
        )
        plot.add(bodies, 
          label: "Rocket Bodies",
          style: (stroke: gradient.linear(..color.map.icefire).sample(75%), thickness: 1pt)
        )
        
        // Create and plot the total objects by summing at each year
        let total = ()
        for year in all_years {
          let total_year = 0
          
          for (y, count) in debris {
            if y == year { total_year += count }
          }
          
          for (y, count) in payloads {
            if y == year { total_year += count }
          }
          
          for (y, count) in bodies {
            if y == year { total_year += count }
          }
          
          total.push((year, total_year))
        }
        
        // Add the total line to the plot
        plot.add(total, 
          label: "Total Objects",
          style: (stroke: gradient.linear(..color.map.plasma).sample(50%), thickness: 1.5pt, dash: "dotted")
        )
      }
    )
  }),
  caption: [Number of Tracked Objects in Low Earth Orbit @SpaceForce2025]
) <tracked>



== Literature Review

Orbital Mechanics for Engineering Students @Curtis2013OrbitalStudents was the primary source of information regarding the background of orbital dynamics for this paper. The models in the book are basic, however they have been vital in aiding the construction of a larger model including all the perturbation sources.

The Astronomical Almanac @2013The2012 provides ephemerides for the sun and moon in the 2012 epoch - the formulae provided are extrapolated by Curtis to fit the J2000.0 epoch. The Almanac’s online companion additionally provides polynomial coefficients for use in the calculation of the position of the moon.

Astronomical Algorithms @Meeus1991Astronomical1991 provides robust calculations for the positions of heavenly bodies with respect to the Earth, including the position of the moon based on the Éphéméride Lunaire Parisienne (ELP) semi-analytical solution. Meeus’ algorithm for solar position provides a higher level of precision than in the Astronomical Almanac, by including a coefficient of cubic time.

The conference paper @Heaton2015AnModel gives an updated solar sail model used by NASA and JPL - assuming a 2.5μm thick kapton sail with 100nm aluminium and chromium coatings on the front and back respectively. //This paper will be used to accurately model the effect of solar sails on bodies during the programming section in the second semester.

The paper “Solar Sail Technology - A State of the Art Review” @Fu2016SolarReview describes the fundamentals of photon-sail interactions, through photon absorption and both specular and diffusive reflection. Additionally, sail shapes are discussed in both rigid and non-rigid forms. The shapes discussed are clipper, quad, butterfly, disk, and heliogyro -- the clipper shape is used in this paper due to its geometric simplicity. 

#figure(
  cetz.canvas({
    import cetz.draw: *
    

    line((-2,0),(0,0),(2,0))
    line((0,2),(0,0),(0,-2))

    arc((0,2), start: 70deg, stop:-70deg, radius: (0.25, 1.05))
    arc((0,0), start: 70deg, stop:-70deg, radius: (0.25, 1.05))
    arc((0,2), start: 110deg, stop:250deg, radius: (0.25, 1.05))
    arc((0,0), start: 110deg, stop:250deg, radius: (0.25, 1.05)) 
    arc((-2,0), start: 170deg, stop:10deg, radius: (1.02, 0.25))
    arc((-2,0), start: -170deg, stop:-10deg, radius: (1.02, 0.25))
    arc((0,0), start: 170deg, stop:10deg, radius: (1, 0.25))
    arc((0,0), start: -170deg, stop:-10deg, radius: (1, 0.25))
    //set-style(fill: black)
    line((-2,0),(0,2),(2,0),(0,-2),(-2,0))

    set-style(stroke: luma(30%), mark: (start: "stealth", fill: luma(30%)))
    line((0,1),(2,1.5))
    line((1,0),(2,1.5))
    line((-1,0),(-2,-1.5))
    line((0,-1),(-2,-1.5))

    content((-2.6,-1.5), [Spars])
    content((2.6,1.5), [Spars])

  }),
  caption: ["Clipper" shape solar sail. Spars are of length $b$.]
)

Finally, “Achievement of IKAROS — Japanese deep space solar sail demonstration mission” @Tsuda2013AchievementMission
describes the success of the IKAROS spacecraft, the first ever spacecraft to demonstrate the use of a solar sail in interplanetary space. In addition, the accumulated acceleration over the course of the mission was approximately #qty[100][m/s], which averages approximately #qty[4e-6][m/s^2].

= Methodology

#let ddot(a) = math.accent(a, math.dot.double)

In order to predict the long-term changes in a body's orbit, a solution to the equation of relative motion, @relmotion, is required.
$ ddot(arrow(r)) = -mu_earth arrow(r)/(norm(arrow(r))^3) + arrow(p) $ <relmotion>

where $mu = G m_earth$, since $m_earth >> m_s$.

It is not possible to obtain an analytical solution to this equation, since the perturbation terms are non-linear -- instead, a numerical solution is required.

The reference frame used for simulation and analysis is an inertial geocentric frame, with the $x$-axis pointing towards the vernal equinox, the $z$-axis pointing towards the celestial North Pole, and the $y$-axis completing the right-handed triad.

== General Model

The model used is a numerical integrator written in MATLAB that calculates the acceleration of a satellite in orbit. The model is based on the two-body problem, with perturbations added on. The perturbations considered are solar radiation pressure, atmospheric drag, solar and lunar gravity, and the $J_2$ zonal harmonic. All calculations within the model are done on the body's state vector $arrow(y)=[r_x,r_y,r_z,v_x,v_y,v_z]^T$, and converted into osculating orbital elements for analysis.

At each time step, the acceleration caused by the Earth's gravity and all the listed perturbations are calculated. The augmented state vector $arrow(y) prime = [v_x, v_y, v_z, a_x, a_y, a_z]^T$ is integrated in MATLAB using the `ode113` solver, where $arrow(v)$ is taken from the state vector at the start of the time step.

The perturbation acceleration, $arrow(p)$, is calculated as the sum of all perturbations, being:
$ arrow(p) = arrow(p)_gamma + arrow(p)_sun + arrow(p)_moon + arrow(p)_J_2 + arrow(p)_rho $

The initial conditions can be given to the model as a state vector or as osculating orbital elements $h$, $e$, $i$, $Omega$, $omega$, and $theta$. The model then converts these into a state vector for integration.

== Perturbation Modelling

For each perturbation, the acceleration is calculated, then added to the two-body acceleration.

=== Solar Radiation Pressure <srp>

// The position of the Sun in the geocentric reference frame is defined in @sunpos.

The algorithm for calculating the position of the Sun is given by Meeus @Meeus1991Astronomical1991. First, the mean longitude of the Sun is 
$ L_sun &= 280.459 + 36000.76983T + 0.0003032T^2 $
and the mean anomaly is 
$ M_sun &= 357.529 + 35999.0503T - 0.0001559T^2 - 0.00000048T^3 $

Next, the eccentricity of the Earth's orbit is $ e_earth &= 0.016708617 - 0.000042037T - 0.0000001236T^2 $

The Sun's equation of centre is $ C &= (1.914602 - 0.004817T - 0.000014T^2)sin(M_dot.circle) \ & + (0.019993 - 0.000101T)sin(2M_dot.circle) \ & + 0.000289sin(3M_dot.circle) $

Then, the true longitude $nu_sun$ and true anomaly $theta_sun$ are calculated as
$ nu_sun &= L_sun + C $
$ theta_sun &= M_sun + C $

The distance between the Sun and Earth is then calculated as
$ norm(arrow(r)_sun) = 149598022.99063(1-e_earth^2)/(1+e_earth cos theta_sun) $

Finally, the obliquity of the ecliptic is calculated as
$ epsilon.alt &= 29.40222 - (46.8150T - 0.00059T^2 + 0.001813T^3)/3600 $ <obliquity>

The position of the Sun is then calculated as:
$ arrow(r)_sun = norm(arrow(r)_sun) cos(nu_sun) arrow(i) + sin(nu_sun)cos(epsilon.alt) arrow(j) +  sin(nu_sun)sin(epsilon.alt) arrow(k)  $ <sunpos>

where $T$ is the number of Julian centuries since J2000.0. The unit vector pointing towards the Sun is then compared with the satellite's position vector to calculate whether the satellite is in the Earth's shadow.

To determine whether a satellite is in shadow, a procedure shown in @shadow can be followed @Curtis2013OrbitalStudents. The angle between the satellite's position vector and its tangent to the Earth's surface is calculated, as well as the Sun. These two angles, $chi_s$ and $chi_sun$, are compared to the angle between the position vectors, $chi_(s sun)$. If $chi_s+chi_sun>chi_(s sun)$, then the satellite is in shadow.

#figure(
  cetz.canvas({
    import cetz.draw: *

    set-style(fill: white)
    circle((0,0), radius: 2, name: "earth")
    set-style(fill: black)
    circle((-5,0.5), radius: 0.05, name: "a", fill: black)
    content("a.south", $a$, anchor: "north")
    circle((5,0.5), radius: 0.05, name: "b", fill: black)
    content("b.north", $b$, anchor: "south", padding: 0.1)

    line("a.center", (-0.6,1.9))
    line("b.center", (0.6,1.9))

    line("a.center", "earth.center")
    line("b.center", "earth.center")

    line("earth.center", (-0.6, 1.9))
    line("earth.center", (0.6, 1.9))


    set-style(fill: none)

    arc((-1,0.1), start: 175deg, stop: 108deg, radius: 1)
    content((-0.65, 0.35), $chi_a$)
    
    arc((1,0.1), start: 5deg, stop: 72deg, radius: 1)
    content((0.65, 0.35), $chi_b$)

    arc((-1.5,0.15), start: 175deg, stop: 5deg, radius: 1.5)
    content((-0, 1.2), $chi_(a b)$)


    set-style(fill: black)
    circle((-5,-2), radius: 0.05, name: "c", fill: black)
    content("c.south", $c$, anchor: "north")
    circle((2,-2.5), radius: 0.05, name: "d", fill: black)
    content("d.north", $d$, anchor: "south-west", padding: 0.1)

    line("c.center", (0,-2))
    line("d.center", (-0.5,-1.94))

    line("c.center", "earth.center")
    line("d.center", "earth.center")

    line("earth.center", (-0.5, -1.94))
    line("earth.center", (0, -2))

    set-style(fill: none)

    arc((-0.94,-0.39), start: 200deg, stop: 270deg, radius: 1)
    content((-0.4, -0.5), $chi_c$)
    
    arc((0.5,-0.6), start: -0.896rad, stop: -100deg, radius: 0.9)
    content((0.65, -0.3), $chi_d$)

    arc((-1.2,-0.5), start: -160deg, stop: -0.896rad, radius:1.3)
    content((0.4, -1.6), $chi_(c d)$)

    set-style(stroke: (dash: "dotted"))

    line("c.center", "d.center")

  }),
  caption: [Visual Demonstration of Shadow Calculations]
) <shadow>
This assumes that the Earth has no atmosphere, and that the Sun is a point source of light. These are valid assumptions since the Earth's atmosphere is thin, and the disc of the sun is small.



The normal force due to solar radiation pressure is defined in @solar for a solar sail @Heaton2015AnModel.

$ (F_gamma)_n = P A_s (1-rho s) ((epsilon_f B_f - epsilon_b B_b)/(epsilon_f + epsilon_b))cos(alpha) \ (F_gamma)_t = -P A (1-rho s) cos(alpha) sin(alpha) $ <solar>

The coefficients are defined in @optical

#figure(table(columns: 7, table.header([*Coefficient*],[$rho$],[$s$],[$B_f$],[$B_b$],$epsilon_f$,$epsilon_b$),
[*Value*],[0.91],[0.94],[0.79],[0.67],[0.025],[0.27]), caption: [Optical Parameters @Heaton2015AnModel.]) <optical>

The cannonball model is used in the force calculation, due to the simplifying assumption that the sail will always be perpendicular to the sun-satellite vector. This assumption sets $alpha$ to 0, eliminating the cosine term in @solar and resulting in no tangential force, which then sets $F_gamma = (F_gamma)_n$. In reality, the sail to be attached should be designed in a way such that the system is stable in attitude. The cannonball model allows the area used for radiation pressure to remain constant throughout the simulation.

In the model, a satellite with no sail will not be affected by solar radiation pressure. The acceleration $arrow(p)_gamma$ is calculated by dividing this force by the mass of the satellite.

=== Solar Gravity <sungrav>

Since the position of the Sun $r_sun$ is known, the acceleration due to solar gravity can be calculated in @solargravity. The value $arrow(r)_(sun\/s)$ is the relative position vector of the satellite to the Sun.

$ arrow(p)_sun = mu_sun (arrow(r)_(sun\/s)/norm(arrow(r)_(sun\/s))^3-arrow(r)_sun/norm(arrow(r)_sun)^3) $ <solargravity>

where $mu_sun$ can be considered to be $G m_sun$ since $m_sun >> m_s$. It is clear that the two terms in the brackets are nearly equal, since the distance from the satellite to the Earth is insignificant compared to the distance to the Sun. Hence, @solargravity can be rewritten as $ arrow(p)_sun = mu_sun / norm(arrow(r)_(sun\/s))^3 [F(q)arrow(r)_sun - arrow(r)] $ <neq> where $ q= (arrow(r) dot 2 arrow(r)_sun - arrow(r))/norm(arrow(r)_sun)^2 $ and $ F(q) = (q^2-3q+3)/(1+(1-q)^(3/2))q $ 
The resulting $arrow(p)_sun$ is then added to the total acceleration before integration. @Curtis2013OrbitalStudents

=== Lunar Gravity

 The position of the moon is calculated using a series of coefficients defined in the Astronomical Almanac @Curtis2013OrbitalStudents @2013The2012. The position of the moon in geocentric coordinates is defined in @moonpos.

$ arrow(r)_moon &= norm(arrow(r)_moon) [cos(delta)cos(lambda) arrow(i) \ &+ (cos(epsilon.alt)cos(delta)sin(lambda)-sin(epsilon.alt)sin(delta)) arrow(j) \ &+ (sin(epsilon.alt)cos(delta)sin(lambda) - cos(epsilon.alt)sin(delta) arrow(k))] $ <moonpos>

where $norm(arrow(r)_moon)$ is calculated from its horizontal parallax: $ norm(arrow(r)_moon) = R_earth/(sin H) $

The horizontal parallax is calculated in @HP, and a visual is shown in @HPfig. $ H = g_0 + sum_(i=1)^4 g_i cos(h_i+k_i T) $ <HP>

#figure(
  cetz.canvas({
    import cetz.draw: *


    circle((0,0), radius: 2, name: "earth")
    circle((5,-2), radius: 0.5, name: "moon")

    line("earth.center", "moon.center", name: "r_moon")
    content("r_moon", $arrow(r)_moon$, anchor: "south", padding: 0.1)
    line("earth.south", "moon.center", name: "r_moon_s")
    line("earth.center", "earth.south", name: "r_e")
    content("r_e", $arrow(R)_earth$, anchor: "east", padding: 0.1)

    line((0.2, -2), (0.2, -1.8), (0, -1.8))
 
    arc((3,-2), start: 180deg, stop: 158deg, radius: 2)
    content((3.5, -1.7), $H$)

    content("earth.center", "Earth", anchor: "south", padding: 0.1)
    content("moon.center", "Moon", anchor: "south", padding: 0.6)


  }),
  caption: [Visual Definition of Horizontal Parallax]
) <HPfig>




$lambda$ and $delta$ are defined in the Astronomical Almanac as $ lambda = b_0+c_0 T + sum_(i=1)^6 a_i sin(b_i +c_i T) $
$ delta = d_0 + sum_(i=1)^4 d_i sin(e_i+f_i T) $
The coefficients $a_i$-$k_i$ are given in @mooncoef.

#figure(
  table(columns: 10, 
  [],table.cell(colspan: 3, [Longitude, $lambda$]), table.cell(colspan: 3, [Latitude, $delta$]), table.cell(colspan: 3, [Horizontal Parallax, $"HP"$]),
  $i$, $a_i$, $b_i$, $c_i$, $d_i$, $e_i$, $f_i$, $g_i$, $h_i$, $k_i$,
  [0],[-],[218.32],[481,267.88],[-],[-],[-],[0.9508],[-],[-],
  [1],[6.29],[135.0],[477,198.87],[5.13],[93.3],[483,202.03],[0.0518],[135.0],[477,198.87],
  [2],[1.27],[259.3],[413,335.36],[0.28],[220.2],[960,400.89],[0.0095],[259.3],[413,335.38],
[3],[0.66],[235.7],[890,534.22],[0.28],[318.3],[6003.15],[0.0078],[253.7],[890,534.22],
[4],[0.21],[269.9],[954,397.74],[0.17],[217.6],[407,332.21],[0.0028],[269.9],[954,397.70],
[5], [0.19],[357.5],[35,999.05], [-],[-],[-],[-],[-],[-],
[6], [0.11],[186.5],[966,404.03], [-],[-],[-],[-],[-],[-],
  ),
  caption: [Coefficients for Lunar Position Calculation @Curtis2013OrbitalStudents @2013The2012.],

) <mooncoef>

Similarly to @solargravity, the acceleration due to lunar gravity is calculated in @moongravity.
$ arrow(p)_moon = mu_moon (arrow(r)_(moon\/s)/norm(arrow(r)_(moon\/s))^3-arrow(r)_moon/norm(arrow(r)_moon)^3) $ <moongravity>

where $mu_moon$ can be considered to be $G m_moon$ since $m_moon >> m_s$. $arrow(p)_moon$ is then added to the total acceleration before integration. Compared to the Sun, the values $arrow(r)_(moon)\/norm(arrow(r)_(moon))^3$ and $arrow(r)_(moon\/s)\/norm(arrow(r)_(moon\/s))^3$ are not nearly equal, so the rearrangements used in @neq are not required.

=== Atmospheric Drag

The atmospheric model used is the US Standard Atmosphere 1970, where the density is defined at 26 points throughout the atmosphere from #qty[100][km] to #qty[1000][km], and can be interpolated with the exponential equation $ rho(z) = rho_i e^(-(z-z_i)\/H_i) $
where $z_i <= z < z_(i+1)$ and $H_i = -(z_(i+1)-z_i)\/ln(rho_(i+1)\/rho_i)$ @Curtis2013OrbitalStudents. 

The atmosphere is assumed to rotate at the same rate as the Earth, so the atmospheric velocity is the cross product of the Earth's angular velocity and the satellite's position vector. $ arrow(v)_"atm" = arrow(r) times arrow(omega)_earth $
The relative velocity of the satellite to the atmosphere is then $ arrow(v)_(s\/"atm") = arrow(v) - arrow(v)_"atm" $

The force due to drag is then calculated as $ arrow(F)_d = - arrow(v)_(s\/"atm")/norm(arrow(v)_(s\/"atm")) 1/2 C_D A_s rho norm(arrow(v)_(s\/"atm"))^2 $ <dragforce>

where $C_D$ is the drag coefficient, $A_c$ is the cross-sectional area of the satellite, and $rho$ is the density of the atmosphere at the satellite's altitude. The acceleration due to drag is then $ arrow(p)_d = arrow(F)_d/m_s $

Finally, the use of the cannonball model in @srp results in the need to calculate the angle of attack of the satellite with respect to the atmosphere. This is done by calculating the angle between the unit vector facing the sun and the satellite's velocity vector. The sine of this angle is then multiplied by the area of the sail to obtain the cross-sectional area.   

=== $J_2$ Zonal Harmonic

It is useful to think in spherical coordinates when considering the $J_2$ zonal harmonic, since the effect is dependent on the latitude and distance of the satellite alone. 
A spherical coordinate system is defined such that the latitude $phi.alt$ is the angle between the satellite and the equatorial plane, and the longitude $phi$ is the angle between the satellite and the vernal equinox. In this system, the rotationally symmetric perturbation is given by @J2 @Curtis2013OrbitalStudents. 

$ Phi(r, phi.alt) = mu/r sum_(k=2)^infinity J_k (R/r)^k P_k cos(phi.alt) $ <J2>

 The Legendre polynomials can be generated using Rodrigues' formula @RodriguesFamily:
$ P_n (x) = 1/(2^n n!) dif^n/(dif x^n)(x^2-1) $

Only the $J_2$ harmonic is considered in this paper, since the zonal harmonics $J_3$ and higher are three orders of magnitude smaller, and can be considered negligible.
As a result, @J2 simplifies to $ Phi(r, phi.alt) = J_2/2 mu/norm(arrow(r)) (R_earth/norm(arrow(r)))^2 (3 cos^2 phi.alt -1) $

The acceleration due to this perturbation is then the negative of the gradient of $Phi$, $ arrow(p)_J_2 = -nabla Phi = -(partial Phi)/(partial x) arrow(i) - (partial Phi)/(partial y) arrow(j) - (partial Phi)/(partial z) arrow(k) 
\ = - ((partial Phi)/(partial r) (partial r)/(partial x) + (partial Phi)/(partial phi.alt) (partial phi.alt)/(partial x)) arrow(i) - ((partial Phi)/(partial r) (partial r)/(partial y) + (partial Phi)/(partial phi.alt) (partial phi.alt)/(partial y)) arrow(j) - ((partial Phi)/(partial r) (partial r)/(partial z) + (partial Phi)/(partial phi.alt) (partial phi.alt)/(partial z)) arrow(k)  $


which, after exhaustive simplification, results in 
$ arrow(p)_J_2 = 3/2 (J_2 mu R_earth^2)/norm(arrow(r))^4 [arrow(r)_x/norm(arrow(r)) (5 arrow(r)_z^2/norm(arrow(r))^2 -1) arrow(i) + arrow(r)_y/norm(arrow(r)) (5 arrow(r)_z^2/norm(arrow(r))^2-1)arrow(j) + arrow(r)_z/norm(arrow(r)) (5arrow(r)_z^2/norm(arrow(r))^2-3)arrow(k)] $
=== Initial Conditions


#abbr.add("TLE", "Two-Line Element", "Two-Line Elements")

Simulations were conducted based on #abbr.a[TLE] data gathered from CelesTrak. A #abbr.a[TLE] encodes a satellite's orbital parameters at epoch, including mean motion, eccentricity, right ascension of the ascending node, argument of periapsis, and mean anomaly. The mean motion and mean anomaly need to be converted to specific momentum and true anomaly respectively. 

To calculate specific angular momentum, first, the semi-major axis is required. This is calculated from the mean motion as $ a = root(3, mu/n^2) $where $n$ is required in radians per second instead of revolutions per day as provided in the #abbr.s[TLE]. The specific angular momentum is then $ h = sqrt(mu a(1-e^2)) $

Next, the true anomaly is computed from eccentric anomaly. Eccentric anomaly is found by numerically solving Kepler's equation, $ M = E - e sin E $ The true anomaly is then $ theta = 2 arctan(sqrt((1+e)/(1-e)) tan E/2) $

After this conversion, the data is in the correct format to be used in the model.

== Validation

During the development of the model, each perturbation was validated individually by comparing results to those provided by Curtis @Curtis2013OrbitalStudents. In some cases, the results provided were calcualted by a different method, for example, the change in osculating elements due to solar radiation pressure was given by using the method of averages. The results found were within a reasonable margin of error to the presented results, and the model was deemed accurate.

= Results

//A series of simulations were conducted on GALILEO-12 to determine the size of solar sail required to deorbit. The eccentricity is shown in @ecc, inclination in @inc, semi-major axis in @sma and perigee in @per. The simulations shown were conducted over a time period of two years. In comparison, a series of simulations conducted with Starlink-1132 is shown in @ecc2, @inc2, @sma2 and @per2. The initial conditions for each simulation are shown in @init.

#figure(
  table(
    columns: 6,
    table.header([*Satelite*], $m_s$, $a_0$, $e_0$, $i_0$, $p_0$),
    [GALILEO-12], qty[733][kg], qty[29589][km], num[5.1e-4], qty[55.562][#math.degree], qty[23195][km],
    [Starlink-1132], qty[260][kg], qty[6922.8][km], num[9.2e-4], qty[53.055][#math.degree], qty[543.43][km]
  ),
  caption: [Initial Conditions for Simulations]
) <init>

#include "plots.typ"

= Discussion

//The results in @ecc, @per, @ecc2, and @per2 show a quasi-periodic variation in eccentricity and periapse altitude, dependent on mass, altitude, and solar sail area. @sma and @sma2 show a relatively constant semi-major axis, with a similar quasi-periodicity. Deorbit can be seen in @sma and @sma2 when the lines shoot towards $R_earth$, but it is easier to see in the periapse graphs where $p$ reaches #qty[100][km]. Finally, @inc shows a much larger variation in inclination than @inc2, which suggests that the inclination requires a higher impulse to affect at lower altitudes. 

The results imply that a deorbit using a solar sail must take place quickly, within the first few months of deployment. In order to achieve this rapid deorbit, a large sail is required with a "critical value" of area. This area is the minimum sail area required to deorbit the satellite within the desired time frame. The critical value is dependent on the satellite's mass, area, and altitude. For GALIILEO-12, the critical value of the half-diagonal is approximately #qty[105][m], while for Starlink-1132, it is approximately #qty[37.5][m]. This results in critical areas of #qty[22050][m^2] and #qty[2812.5][m^2], and area-to-mass ratios of #num[30.08] and #num[10.82] respectively.

The larger critical area for GALILEO-12 is intuitive, since its mass is much larger than that of Starlink-1132, and its orbit is much higher.

= Conclusions

The data shows that a solar sail can be used to deorbit an inactive body, and the size of the sail is dependent on the initial conditions of the satellite. It was found that there is a critical value of the area of the sail required to achieve a deorbit. The critical area is dependent on the satellite's mass and altitude. The critical area-to-mass ratio for GALILEO-12 was found to be #num[30.08], and for Starlink-1132 it was found to be $10.82$. Additionally, the results show that the sail causes a quasi-periodicity in the satellites osculating orbital elements, and that deorbit must be achieved in the first dip in the elements, or deorbit will not occur within the 25 year limit. A "clipper" shaped sail was used due to its geometric simplicity, and the small number of spars required to maintain tension in the membrane.

Future research should involve investigating a solar hybrid propusion method to deorbit larger objects in geosynchronous graveyard orbits. In addition, the structure of the sail should be investigated to optimise performance in both radiation-dominated and drag-dominated regimes. Finally, alternative sailing schemes that require active control should be investigated in order to further accelerate the deorbit process.

#show link: underline
#box(bibliography("ref.bib", title: "References", style: "institute-of-electrical-and-electronics-engineers"))

// #heading(numbering: none, [Appendix])
// #box([Insert any appendix text into a \#box - it will be excluded from the word count. Remember appendices should be limited ])

#v(1fr)
#align(center, box(width: 60%, [This paper was written using #link("https://typst.app")[Typst], a new markup-based typsetting system for the sciences, designed to be an alternative #LaTeX and Word.]))

// AI statement 
#pagebreak()

#box[
  
#heading(numbering: none, [Generative AI usage in assessments – disclosure form], outlined: false)

#show link: set text(fill: blue)

By submitting this form as part of an assessment, you confirm that your disclosed usage of generative AI tools is accurately accounted for. Disclosure through this form does not absolve you of the requirement to follow #link("https://www.strath.ac.uk/professionalservices/studentexperience/studentlifecycle/downloadsforstudents")[the university’s policies and procedures] surrounding academic honesty and integrity. Please see the university’s policies and procedures in addition to your department’s #link("https://www.strath.ac.uk/engineering/mechanicalaerospaceengineering/student-information/")[undergraduate handbook] for more specific guidance on the use of generative AI.

#table(columns: (3.5fr, 10fr), 
[What generative AI tools did you use?],[ChatGPT, Claude, GitHub Copilot],
[Explain the reasoning for your use of these tools.],[They have been very helpful for generating code snippets for the project],
[Describe how you used it/them. You may wish to include a selection of representative prompts or links to your chats.],[All the tools have been used to generate code snippets for the project, as well as checking code correctness and debugging assistance. Additionally, GitHub Copilot has been used to replace words when there are multiple instance to be replaced; for example, when producing this document, the colour schemes in the plots were changed a few times. Copilot was used to replace all the instances of one colour gradient (e.g. plasma) at once, as in Typst, the colours are defined for each line in the plot.],
[Identify any risks introduced by your use of AI and how you mitigated these risks. Describe your process of quality assurance.],[My intellectual property was protected by only allowing any AI to see code in the Typst documents rather than written sections. Code segments generated by generative AI were checked for correctness and validated against literature before inclusion. Generated Typst segments were checked for correctness by compiling a seperate document with the generated segments in.]
)]