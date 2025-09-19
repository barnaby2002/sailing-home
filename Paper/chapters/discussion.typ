#import "@preview/wordometer:0.1.4": word-count, total-words
#import "@preview/hydra:0.5.1"
#import "@preview/cetz:0.3.4"
#import "@preview/abbr:0.2.3": *
#import "@preview/cetz-plot:0.1.0"
#import "@preview/fancy-units:0.1.1": qty, num
#import "@preview/lilaq:0.2.0" as lq
#import "@preview/muchpdf:0.1.1": muchpdf

#word-count( total => [

= Discussion

== Passive Stability <passive>
The results imply that a deorbit using a solar sail must take place quickly, within the first few months of deployment. In order to achieve this rapid deorbit, a large sail is required with a "critical value" of area. This area is the minimum sail area required to deorbit the satellite within the desired time frame. The critical value is dependent on the satellite's mass, area, and altitude. For GALIILEO-12, the critical value of the half-diagonal is approximately #qty[105][m], while for Starlink-1132, it is approximately #qty[37.5][m]. This results in critical areas of #qty[22050][m^2] and #qty[2812.5][m^2], and area-to-mass ratios of #num[30.08] and #num[10.82] respectively.

The larger critical area for GALILEO-12 is intuitive, since its mass is much larger than that of Starlink-1132, and its orbit is much higher.

== Active Control <active>

Similarly to @passive, there is a critical area-to-mass ratio that can be found from the simulation data. All the deorbits occur when $A\/m=100$, but are not dependent on inclination or initial altitude. The independence between this deorbit time and inclination may be due to the constant initial #a[RAAN] $Omega_0$ in this simulation data. It is important to note that deorbit events do occur at lower area-to-mass ratios than in the passive approach when $a$ is high, with events occuring when $A\/m approx 10$ - this shows that the active deorbiting method is more effective than the passive method. It can be seen that the critical value of the area-to-mass ratio lies between #num[1] and #num[100], lower $A\/m$ values apply for higher values of $a_0$.

== Comparison to Near-Instantaneous Impulse
This section will outline how the effectiveness of the solar sail can be compared to a chemical-engined de-orbiter to apply a near-instantaneous impulse at apoapsis. In order to find the $Delta v$ required to deorbit a satellite, the orbital elements of the desired orbit are required. For simplicity, the perigee altitude of the desired orbit is assumed to be #qty[100][km].

@impulse shows the effects of an instantaneous impulse at apogee, while @spiral shows the theoretical trajectory of a deorbiting sailcraft.

#figure(
  cetz.canvas({
    import cetz.draw: *

    // Initial orbit (known values)
    let a0 = 2.5
    let e0 = 0.2
    let r_a = a0 * (1 + e0)
    let c0 = a0 * e0
    let b0 = a0 * calc.sqrt(1 - calc.pow(e0,2))

    // Deorbit orbit: choose e_new, calculate a_new to keep same apogee
    let e1 = .7
    let a1 = r_a / (1 + e1)
    let c1 = a1 * e1
    let b1 = a1 * calc.sqrt(1 - calc.pow(e1,2))

    // Focus is Earth (common)
    let focus = (0, 0)

    // Centers of ellipses
    let centre_old = (x: -c0, y: 0)
    let centre_new = (x: -c1, y: 0)

    // Draw orbits
    set-style(stroke: (dash: "dashed"))
    circle(centre_new, radius: (a1, b1), name: "Post-Impulse")

    set-style(stroke: black)
    circle(centre_old, radius: (a0, b0), name: "Initial Orbit")

    // Central body
    set-style(fill: green)
    circle(focus, radius: 0.3)

    // Apogee marker (same location for both)
    set-style(fill: red)
    circle((x: -r_a, y: 0), radius: 0.05, name: "apogee")

    content("apogee.west", [Apogee], anchor: "east", padding: 0.2)
  }), caption: [
    Effect of a retrograde impulse at apogee
  ]
) <impulse>

#figure(
  cetz.canvas({
    import cetz.draw: *

    // Initial orbit (known values)
    let a0 = 2.5
    let e0 = 0.2
    let r_a0 = a0 * (1 + e0)
    let r_p0 = a0 * (1 - e0)
    
    // Draw multiple orbits showing spiral trajectory
    // Each orbit will have decreasing periapsis and increasing apoapsis
    
    // Number of orbits to show
    let orbit_count = 5
    
    // Draw initial orbit
    let c0 = a0 * e0
    let b0 = a0 * calc.sqrt(1 - calc.pow(e0, 2))
    
    // Focus is Earth (common for all orbits)
    let focus = (0, 0)
    
    // Centers of initial ellipse
    let centre_initial = (x: -c0, y: 0)
    
    // Draw initial orbit
    set-style(stroke: black)
    circle(centre_initial, radius: (a0, b0), name: "Initial Orbit")
    
    // Draw evolving orbits
    for i in range(1, orbit_count + 1) {
      // Calculate how orbit evolves - periapsis decreases, apoapsis increases
      let r_p = r_p0 * (1 - 0.15 * i)  // Periapsis decreases
      let r_a = r_a0 * (1 + 0.1 * i)   // Apoapsis increases
      
      // Calculate new orbital elements
      let e_new = (r_a - r_p) / (r_a + r_p)
      let a_new = (r_a + r_p) / 2
      
      // Calculate parameters for drawing ellipse
      let c_new = a_new * e_new
      let b_new = a_new * calc.sqrt(1 - calc.pow(e_new, 2))
      
      // Calculate center of new ellipse
      let centre_new = (x: -c_new, y: 0)
      
      // Draw orbit with consistent dotted style (no fading)
      set-style(stroke: (dash: "dotted"))
      circle(centre_new, radius: (a_new, b_new), name: "orbit" + str(i))
    }
    
    // Central body
    set-style(fill: green, stroke: black)
    circle(focus, radius: 0.3)
    set-style(fill: red)
    
    // Add direction arrow to show evolution
    // set-style(stroke: rgb(200, 0, 0), mark: (end: "stealth"))
    // bezier((x: -r_a0 - 0.2, y: 0), (x: -r_a0 * 1.3, y: 0.5), (x: -r_a0 * 1.5, y: 0))
    
    // Label key points
    circle((-r_a0, 0), radius: 0.05)
    content((x: -r_a0 + 0.2, y: -0.5), [Initial Apogee], anchor: "west")
    circle((r_p0, 0), radius: 0.05)
    content((x: r_p0 + 0.2, y: 0), [Initial Perigee], anchor: "west")
  }), caption: [
    Spiraling trajectory under solar sail effects
  ]
) <spiral>


The orbital elements of the initial orbit are known from the initial conditions. The desired eccentricity is then calculated in @edes,
$ e_"des" = (norm(arrow(r)_a) - norm(arrow(r)_p)_"des") / (norm(arrow(r)_a) + norm(arrow(r)_p)_"des" ) $ <edes>

where $norm(arrow(r)_p)_"des"$ is the perigee radius of the desired orbit, and $norm(arrow(r)_a)$ is the apogee radius of the initial orbit. Next, the periapsis of the initial orbit is calculated in @rperigee.
$ r_p = h^2/mu 1/(1+e) $ <rperigee>

Combining @edes and @rperigee then solving for $h$ gives the specific angular momentum of the desired orbit in @hdes.

$ h_"des" = sqrt(2 mu) sqrt((r_a r_p_"des")/(r_a + r_p_"des")) $ <hdes>

Finally, this value of $h_"des"$ allows the calculation of the required speed at apogee in @vdes.

$ norm(arrow(v)_a)_"des" = h/norm(arrow(r)_a) $ <vdes>

The difference between $norm(arrow(v)_a)_"des"$ and $norm(arrow(v)_a)$ is the instantaneous $Delta v$ required to de-orbit the satellite. This is shown in @delta-v.
$ Delta v = norm(arrow(v)_a) - norm(arrow(v)_a)_"des" $ <delta-v>

@delta-v-sma shows the $Delta v$ required to de-orbit a satellite from the initial conditions used in @strat1, as well as the measured $Delta v$ from simulation.


#let a1 = 7000
#let a2 = 11300
#let a3 = 15600
#let a4 = 19900
#let a5 = 24200
#let a6 = 28500
#let a7 = 32800
#let a8 = 37100
#let a9 = 41400
#let a10 = 45700
#let a11 = 50000
#let RE = 6378000
#let mu = 3.986e14

#let Dv(a) = {
  calc.round(calc.sqrt(mu/(1000*a)) - calc.sqrt(2*mu)*calc.sqrt(a*1000*(100+RE)/((1000*a)+100+RE))/(1000*a), digits: 2)
}
#figure(table(
columns: 2,
table.header([*Semi-Major Axis $a_"init"$* (km)], [*$Delta v$ required* (m/s)]),
[#a1],[#Dv(a1)],
[#a2],[#Dv(a2)],
[#a3],[#Dv(a3)],
[#a4],[#Dv(a4)],
[#a5],[#Dv(a5)],
[#a6],[#Dv(a6)],
[#a7],[#Dv(a7)],
[#a8],[#Dv(a8)],
[#a9],[#Dv(a9)],
[#a10],[#Dv(a10)],
[#a11],[#Dv(a11)],
),caption: [$Delta v$ required to de-orbit and resulting solar sail $Delta v$]) <delta-v-sma>

In order to compare these values to the sail, the $Delta v$ caused by the sail can be caluclated by integrating the acceleration over time. $ Delta v_gamma = integral_(t_0)^(t_f) norm(arrow(p)_gamma) dif t $

Comparing the $Delta v$ results from @deltav-24200 and @delta-v-sma, the $Delta v$ required to deorbit a satellite using a solar sail is significantly more than that of a chemical engine, for example, the case where $a_0=#qty[24200][km], i_0=60degree$, #qty[3426][m/s] was accumulated by the sail with $A\/m=100$, and #qty[1437][m/s] would be required from a deorbiter.

== Spacecraft Requirements <requirements>

For all three methods of deorbiting, a servicing spacecraft would be required to rendezvous with the defunct satellite, capture it, and stop it tumbling. For sail attachment, the servicing craft could carry multiple sails, and attach them to multiple satellites in one mission - this complex mission profile would require the spacecraft to be able to capture multiple objects, and deploy multiple sails - this would require a large amount of $Delta v$, but would be able to deorbit multiple objects in one mission. Ideally, the $Delta v$ cost of the mission would be less than the $Delta v$ required to deorbit the objects using a chemical engine. 

=== Design and Engineering Considerations

The largest challenge a solar sail structure would face would be micrometeorite impacts, after which the membrane should not be punctured, and if so, should not tear under tension. In addition, the sail should be able to withstand the drag forces in the upper atmosphere. Finally, the structure of the satellite and sail should be able to withstand the thermal cycling from solar radiation.

=== Attitude Control

Methods of active control are described by Fu et al. @Fu2016SolarReview, for example using solar "vanes" or shifted wings to control the attitude of the sail, shown in @control. Alternatively, a set of reaction wheels or a magnetorquer could be used for attitude control. Both of these methods would require an amount of power to feed - this power could be obtained from a solar panel on the sail membrane - which would reduce the effectiveness of the sail - or mounted perpendicular to the back face of the sail to harvest power when the satellite is in a low-pressure configuration. 

#import "@preview/subpar:0.2.2"

#subpar.grid(
  figure(
    cetz.canvas({
      import cetz.draw: *

      line((0,0),(y: 2))
      line((0,0),(y: -2))
      line((0,0),(x: 2))
      line((0,0),(x: -2))

      line((y:2), (x:2), (y:-2),(x:-2),(y:2))

      line((y:2), (x:1,y:3), (x:-1,y:3), (y:2))
      line((x:2), (x:3,y:1), (x:3,y:-1), (x:2))
      line((y:-2), (x:1,y:-3), (x:-1,y:-3), (y:-2))
      line((x:-2), (x:-3,y:1), (x:-3,y:-1), (x:-2))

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



    }), caption: [Control Vanes]
  ), <a>,

  figure(
    cetz.canvas({
      import cetz.draw: *

      let len = 3
      let slen = 2

      line((0,0),(y: len))
      line((0,0),(y: -len))
      line((0,0),(x: len))
      line((0,0),(x: -len))

      line((y:len), (x:len), (x:slen),(y:-slen),(x:-slen),(x:-len),(y:len))

      set-style(stroke: (dash: "dotted"))
      line((x:len), (y:-len),(x:-len))
      set-style(stroke: (dash: none))

      let ycontrol = 0.35
      let xcontrol = len/2
      let xcontrol-short = slen/2

      bezier((x:-len),(0,0),(-1,ycontrol))
      bezier((x:-slen),(0,0),(-xcontrol-short,-ycontrol))
      bezier((x:len),(0,0),(1,ycontrol))
      bezier((x:slen),(0,0),(xcontrol-short,-ycontrol))
      bezier((y:-slen),(0,0),(ycontrol,-xcontrol-short))
      bezier((y:-slen),(0,0),(-ycontrol,-xcontrol-short))
      bezier((y:len),(0,0),(ycontrol,1))
      bezier((y:len),(0,0),(-ycontrol,1))


    }), caption: [Shifted Wings]
  ), <b>,
  label: <control>,
  caption: [Solar Control Strategies],
  columns: (1fr,1fr)
)

An alternative method of attitude control is to use #pla[RCD], similar to the #a[IKAROS] spacecraft @Tsuda2013AchievementMission. This method is flight-proven, as #a[IKAROS] used the #pla[RCD] to rotate its angular momentum vector by #num[180]#math.degree using minimal fuel, and extensively used the #pla[RCD] to control its attitude throughout the mission. 

=== Deployment Mechanisms

For a rigid sail design, the spars can be deployed using a spring mechanism, and the membrane can deploy with the spars, or on a rope mechanism after spar extension. Non-rigid sails can be deployed simply by spinning up the spacecraft, as the centrifugal force will deploy the sail, and keep it taut after deployment @Fu2016SolarReview.

])