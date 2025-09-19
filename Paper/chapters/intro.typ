#import "@preview/abbr:0.2.3": *
#import "@preview/cetz:0.3.4"
#import "@preview/lilaq:0.2.0" as lq
#import "@preview/fancy-units:0.1.1": qty, num

#add("JAXA", "the Japanese Aerospace Exploration Agency")
#add("ESA", "the European Space Agency")
#add("NASA", "the National Aeronautics and Space Administration")
#add("IKAROS", "Interplanetary Kite-craft Accelerated by Radiation Of the Sun")

= Introduction

Since the first man-made object was placed in orbit in 1957 @Sputnik1, the number of objects in Earth orbit has increased substantially @SpaceForce2025, especially since the first launch of the Starlink constellation in 2020. Orbital debris poses a significant risk to operational satellites, inhabited space stations, and future launch capability with the onset of "Kessler Syndrome" @KesslerSyndrome. As of March 2025, #a[ESA] estimates the number of debris objects in Earth orbit over #qty[1][cm] is estimated to be over #num[1.25e6], and the number of defunct satellites is approximately #num[3000] @EsaSpaceDebris.

A graph to show the distribution of objects in orbit over time is shown in @spacedeb, where PF represents payload fragmentation, PD represents payload debris, PM means Payload Mission Related Object, RB means Rocket Body, RF means Rocket Fragmentation Debris, RM represents Rocket Mission Related Objects, and UI is unidentified @EsaEnvReport.

#figure(image("../../Figures/Number_of_space_debris_objects.png"),caption:[Space Debris Distribution]) <spacedeb>

The threat of in-orbit collision is real, as evidenced by the collision between Kosmos2251 and Iridium-33 in 2009 @IridiumKosmos.

Regulations have been introduced worldwide to combat this issue, including #a[ESA] mandating a new satellite have a 90% chance of successful passivation outside of protected orbits, and a 95% chance in protected areas @ESASDM2023. Additionally, the U.S. Federal Communications Commission issued a penalty to Dish Network for failing to move the EchoStar-7 satellite to a graveyard orbit @DishNetworkFine. Despite such interventions, the sheer rate of satellite launches - particularly from large constellations - continues to worsen orbital congestion.


== In this paper
A wide range of end-of-life and active debris removal techniques have been proposed, including robotic capture, harpoons, electrodynamic tethers, drag augmentation devices, and solar sails. Among these, solar sails offer a promising solution due to their passive, fuel-free nature and scalability across satellite platforms. By harnessing solar radiation pressure to gradually reduce orbital energy, solar sails can induce long-term orbital decay without the need for onboard propulsion.

This paper investigates the application of solar sail technology for the deorbiting of defunct satellites in low to medium Earth orbits (Up to #qty[35000][km] altitude). A numerical integrator model with a variable timestep is developed to simulate the effects of solar radiation pressure, atmospheric drag, the Earth's oblateness ($J_2$), and third-body gravitational influences on the long-term orbital evolution of debris objects. Both passively stable and actively controlled sails are analyzed and benchmarked against traditional rocket-powered deorbit strategies. The #a[IKAROS] mission by #a[JAXA] provides validation data and context for this study. By quantifying $Delta v$ requirements and time to demise, the work aims to evaluate the practical feasibility of solar sails as a scalable, fuel-free deorbiting solution, where a single servicing spacecraft could deorbit multiple other craft.