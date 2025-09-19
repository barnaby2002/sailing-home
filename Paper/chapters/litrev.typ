#import "@preview/fancy-units:0.1.1": qty, num
#import "@preview/cetz:0.3.4"
#import "@preview/abbr:0.2.3": *

= Literature Review

#let earth = math.plus.circle
#let sun = math.dot.circle
#let moon = math.circle

#add("NASA", "National Aeronautics and Space Administration")
#add("JPL", "Jet Propulsion Laboratory")
#add("SRP", "Solar Radiation Pressure")

== Radiation Modelling

Fu et al. @Fu2016SolarReview describes the fundamentals of solar sail technology as of 2016, including the physics of #a[SRP], the interaction between the photons and the sail surface, methods of sailing and attitude control, and sailing in practice. The fundamental principle of sailing is the transfer of momentum from solar photons to the sail surface, as a photon's momentum is described by Einstein in @einstein, where $E$ is the relativistic energy of the photon, $c$ is the speed of light in a vacuum, and $p$ is the momentum. This simplification is possible since a photon has no rest mass.
$ E = p c $ <einstein>
Assuming all the momentum from the photon is transferred to the sail, the #a[SRP] on the sail is shown in @pressureq, where $P_(s r)$ is the #a[SRP], $f$ is the force applied to the sail, $A$ is the area of the sail, and $W$ is the local radiative flux.
$ P_(s r)=f/A=W/c $ <pressureq>
The radiative flux at Earth distance is given by @radiativeflux, where $Lambda_sun$ is the luminosity of the Sun, $arrow(r)_earth$ is the position of the Earth with respect to the Sun, and $A$ is the area of the sail.
$ W_earth = Lambda_sun/(4 pi norm(r_earth)^2) = #qty[1354.1][W/m^2] $ <radiativeflux>
Hence, the radiation pressure experienced at Earth-distance from the Sun is shown in @pressuredist.
$ P_(s r) = W_earth/c = #qty[4.52][μPa] $ <pressuredist>
#add("SMA", "Semi-Major Axis")
The distance between the Sun and Earth is large compared to the #a[SMA] of satellite in medium-Earth orbit, so the distance between the Sun and Earth is assumed to be constant. 

The effects of non-specular radiation are discussed, where the total reflection of light is assumed to be part specular, and part Lambertian. @lambertian shows an example of perfect Lambertian reflection and specular reflection @Heaton2015AnModel.

#figure(
  cetz.canvas({
    import cetz.draw: *

    line((x:-5),(x:5))

    //arc((x:-4), start: 180deg, stop: 0deg, radius: 4)
    //circle((0,2), radius: 2)
    // Define number of lines
    let N = 11  // Use an odd number to have a vertical middle line
    // Calculate the angular spacing
    let angle_step = 360deg / N
    let middle = calc.floor(N / 2)
    // Draw the N lines
    for i in range(N) {
      // Calculate angle - center at 90° for vertical middle line
      let angle = 90deg + (i - middle) * angle_step
      // Calculate point on circle centered at (0,2) with radius 2
      let x = 2 * calc.cos(angle)
      let y = 2 + 2 * calc.sin(angle)
      // Draw line from origin to this point
      line((0,0), (x, y), stroke: red, mark: (end: "stealth", fill: red))
    }

    let incidence = 2
    
    line((-3.5,incidence), (0,0), stroke: yellow, mark: (end: "stealth", fill: yellow))
    line((0,0), (3.5,incidence), stroke: yellow, mark: (end: "stealth", fill: yellow))

    content((0,4.5), [Diffuse Reflection])
    content((-3.5,2.25), [Incident Beam])
    content((3.5,2.25), [Specular Reflection])
    
    content((0,0), anchor: "north", padding: 0.25, [Sail Surface])

  }), caption: [Perfect Lambertian & Specular Reflection]
) <lambertian>
The effects of absorptivity and transmissivity are also discussed, where the sum of the four coefficients is equal to one.  In contrast, Heaton and Artusio-Glimpse @Heaton2015AnModel present a model updated from the 1978 Halley mission concept. The equations presented, and used in this paper, are shown in @solar. 

$ (F_gamma)_n &= -P_(s r) A_s (1-rho s) cos^2 alpha - P_(s r) A_s B_f (1-s) rho cos alpha \ &- P_(s r) A_s (1-rho) ((epsilon_f B_f - epsilon_b B_b)/(e_f + e_b))cos(alpha) \ (F_gamma)_t & = -P_(s r) A_s (1-rho s) cos(alpha)sin(alpha) $ <solar>

In addition, optical constants for a #qty[2.5][μm] thick mylar sail are re-derived from the original Halley's Comet mission concept @halleys. The coefficients are shown in @optical, where $B$ are the non-Lambertian coefficients, and $epsilon$ are the emissivities.

#figure(table(columns: (2fr,2fr,2fr,1.5fr,1.3fr,1fr,1fr), table.header(table.cell(rowspan: 2, [*Coefficient*]),table.cell(rowspan: 2,[Reflectance\ $rho$]),table.cell(rowspan: 2, [Specular\ Reflectance \ $s$]),table.cell(colspan: 2, [Non-Lambertian Coefficients]), table.cell(colspan: 2, [Emissivity]), [$B_f$],[$B_b$],$epsilon_f$,$epsilon_b$),
[*Value*],[0.91],[0.94],[0.79],[0.67],[0.025],[0.27]), caption: [Optical Parameters]) <optical>

The primary differences between the models presented by Fu et al. and Heaton and Artusio-Glimpse are the inclusion of the non-Lambertian coefficient, which includes surface imperfections which would cause a non-perfect Lambertian reflection distribution, and the inclusion of absorbtivity, which allows for a non-perfect reflective surface. 

Moreover, Fu et al. discusses sail geometries and deployment methods. Rigid and non-rigid geometries are discussed, with rigid sails requiring a higher mass fraction dedicated to structural components to keep the reflective membrane taut, while a non-rigid sail can be deployed through a centrifugal force. The #a[IKAROS] spacecraft used a square, non-rigid sail deployed by adjusting the spacecraft spin rate @Tsuda2013AchievementMission.  

Tsuda et al. @Tsuda2013AchievementMission describe the success of the #a[IKAROS] spacecraft, the first mission to demonstrate a solar sail in deep space. A force of #qty[1.12][mN] was measured shortly after deployment on the #qty[20][m]-span square sail - this combined with the spacecraft wet mass of #qty[307][kg] results in an area-to-mass ratio of #qty[0.64][m^2/kg]. The spacecraft was able to achieve a $Delta v$ of approximately #qty[100][m/s] over the course of the mission, which is approximately #qty[4e-6][m/s^2]. #a[IKAROS]'s sail was made of a #qty[7.5][μm] thick ISAS-TPH polyimide membrane, with flexible solar cells, as well as a #add("LCD", "Liquid Crystal Display") #a[LCD] based #add("RCD", "Reflectance Control Device") #a[RCD] to control the reflectance of the sail in order to provide attitude control.

Using the area of #a[IKAROS]'s sail in @solar gives an estimated force of #qty[0.136][mN] - while this is significantly different than the observed force on #a[IKAROS], this model will be used anyway, as it is informing the mission design of multiple #a[NASA] missions, such as NEA Scout @heaton2017near with a reduced specular fraction of #num[0.89].

== Material Selection
#add("PI", "polyimide")
#add("AO", "atomic oxygen")

The performance of solar sails is inherently linked to the mechanical and optical properties of their constituent materials, which influence both the magnitude of the radiation pressure force and the sail's resistance to degradation in space. Usually, #a[PI] films are chosen for films on spacecraft due to their high strength-to-weight ratio, thermal stability, and radiation resistance, and are used in solar sails, as well as insulation devices, circuit insulators, and flexible components in solar cells @polyimide. The #a[IKAROS] spacecraft used a polyimide film with a thickness of #qty[7.5][μm] for the structure of its sail for this purpose. However, #a[PI] films are susceptible to erosion in lower Earth orbits due to the presence of #a[AO] in the atmosphere, at rates above #num[1e6] atoms per cubic centimetre. At orbital speeds in #a[LEO], the #a[AO] impacts the films with energy between #num[4.0] and #qty[5.0][eV], which can oxidise the film and break bonds, causing mass to be shed from the film. The sails used in this paper, as well as by Heaton @Heaton2015AnModel are #qty[2.5][μm] thick, with a #qty[100][nm] aluminium coating on the front, and a chromium coating on the back - these coatings would protect the polyimide due to the metals forming oxide layers @polyimide, as well as providing the reflective properties desirable for solar sailing.

== In-Orbit Servicing and Manufacturing

#add("ISAM", "In-Space Servicing, Assembly and Manufacturing")

In order for a sail to be attached to a defunct satellite, some #a[ISAM] capability is required in order to rendezvous with and capture the satellite. #a[ISAM] has been conducted in the past, with servicing missions to the Hubble Space Telescope conducted in 1993, 1997, 1999, 2002, and 2009 @hstservice, as well as the Mission Extension Vehicles launched on 2019 and 2020 to extend the life of two Intelsat satellites @performancemev. In addition, the #a[ISAM] field is developing at a rapid pace, with companies such as Astroscale developing end-of-life and active debris removal missions @astroscale. The capability to service a satellite is a key enabler for this project, as current defunct satellites are unable to deorbit themselves.






















/*Orbital Mechanics for Engineering Students @Curtis2013OrbitalStudents was the primary source of information regarding the background of orbital dynamics for this paper. The models in the book are basic, however they have been vital in aiding the construction of a larger model including all the perturbation sources.

The Astronomical Almanac @2013The2012 provides ephemerides for the sun and moon in the 2012 epoch - the formulae provided are extrapolated by Curtis to fit the J2000.0 epoch. The Almanac’s online companion additionally provides polynomial coefficients for use in the calculation of the position of the moon.

Astronomical Algorithms @Meeus1991Astronomical1991 provides robust calculations for the positions of heavenly bodies with respect to the Earth, including the position of the moon based on the #add("ELP", "Éphéméride Lunaire Parisienne") #l[ELP] semi-analytical solution. Meeus’ algorithm for solar position provides a higher level of precision than in the Astronomical Almanac, by including a coefficient of cubic time.

The conference paper @Heaton2015AnModel gives an updated solar sail model used by #add("NASA", "National Aeronautics and Space Administration") #l[NASA] and #add("JPL", "Jet Propulsion Laboratory") #l[JPL] - assuming a #qty[2.5][μm] thick kapton sail with #qty[100][nm] aluminium and chromium coatings on the front and back respectively.

The paper “Solar Sail Technology - A State of the Art Review” @Fu2016SolarReview describes the fundamentals of photon-sail interactions, through photon absorption and both specular and diffusive reflection. Additionally, sail shapes are discussed in both rigid and non-rigid forms. The shapes discussed are clipper, quad, butterfly, disk, and heliogyro. The simplest rigid geometry, "clipper", is shown in @clipper, however a perfectly square sail was chosen for analysis due to the geometric simplicity.

#figure(
  cetz.canvas({
    import cetz.draw: *

    line((0,0),(y: 2))
    line((0,0),(y: -2))
    line((0,0),(x: 2))
    line((0,0),(x: -2))

    line((y:2), (x:2), (y:-2),(x:-2),(y:2))

    let control = 0.35

    bezier((x:-2),(0,0),(-1,control))
    bezier((x:-2),(0,0),(-1,-control))
    bezier((x:2),(0,0),(1,control))
    bezier((x:2),(0,0),(1,-control))
    bezier((y:-2),(0,0),(control,-1))
    bezier((y:-2),(0,0),(-control,-1))
    bezier((y:2),(0,0),(control,1))
    bezier((y:2),(0,0),(-control,1))

    set-style(stroke: luma(30%), mark: (end: "stealth"), fill: luma(30%))

    line((-2,-1.5), (-1,0))
    line((-2,-1.5), (0,-1))
    line((2,1.5), (1,0))
    line((2,1.5), (0,1))

    content((-2,-1.5), text(fill: luma(30%), [Spars]), anchor: "east", padding: 0.1)
    content(( 2, 1.5), text(fill: luma(30%), [Spars]), anchor: "west", padding: 0.1)

  }), caption: ["Clipper" shape solar sail. Spars are of length $b$.]
) <clipper>

Finally, "Achievement of IKAROS -- Japanese deep solar sail demonstration mission" @Tsuda2013AchievementMission describes the success of the #a[IKAROS] spacecraft by the #a[JAXA], the first ever spacecraft to demonstrate the use of a solar sail in interplanetary space. The spacecraft was equipped with a #qty[20][m]-span square sail, resulting in an area-to-mass ratio of #qty[0.65][m^2/kg]. In addition, the measured force on the sail at deployment was measured to be #qty[1.12][mN], and the $Delta v$, or total change in velocity across the transit period, was measured to be approximately #qty[100][m/s], which averages approximately #qty[4e-6][m/s^2]. This quantity is compared to the acceleration caused on the simulated spacecraft in this paper for validation purposes. */