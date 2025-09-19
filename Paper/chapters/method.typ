#import "@preview/cetz:0.3.4"
#import "@preview/abbr:0.2.3": *
#import "@preview/cetz-plot:0.1.0"
#import "@preview/lilaq:0.1.0" as lq
#import "@preview/muchpdf:0.1.1": muchpdf
#import "@preview/fancy-units:0.1.1": qty, unit, num

#let sun = math.dot.circle
#let earth = math.plus.circle
#let moon = math.circle

= Methodology

#let ddot(a) = math.accent(a, math.dot.double)

In order to predict the long-term changes in a body's orbit, a solution to the equation of relative motion, @relmotion, is required @Curtis2013OrbitalStudents.
$ ddot(arrow(r)) = -mu arrow(r)/(norm(arrow(r))^3) + arrow(p) $ <relmotion>

where $mu$ is the gravitational parameter, and is equal to $G(m_a + m_b)$. In the case of Earth orbits, $m_a=m_earth$ and $m_b=m_s$. 

It is not possible to obtain an analytical solution to this equation, since the perturbation terms are non-linear -- instead, a numerical solution is required.

The reference frame used for simulation and analysis is an inertial geocentric frame, with the $x$-axis pointing towards the vernal equinox ($gamma$), the $z$-axis pointing towards the celestial north pole, and the $y$-axis completing the right-handed triad.

#figure(
  cetz.canvas({
    import cetz.draw: *
    circle((0,0), radius: 1)

    arc((1,0), start: 0deg, stop: -180deg, radius: (1,0.5))
    arc((0,1), start: 90deg, stop: 270deg, radius: (0.5,1))
    set-style(stroke: (dash:"dashed"))
    arc((1,0), start: 0deg, stop: 180deg, radius: (1,0.5))
    arc((0,-1), start: -90deg, stop: 90deg, radius: (0.5,1))

    set-style(stroke: (dash: none))
    line((0,0), (x: 2), name: "y")
    line((0,0), (y: 2), name: "z")
    line((0,0), (z: 2), name: "x")

    line((z: 0.2), (x: 0.2, z: 0.2))
    line((z: 0.2), (y: 0.2, z: 0.2))
    line((z: 0.2, y: 0.2), (y: 0.2))
    line((z: 0.2, x: 0.2), (x: 0.2))
    line((x: 0.2), (x: 0.2, y: 0.2))
    line((y: 0.2), (y: 0.2, x: 0.2))


    content("x.end", $x$, anchor: "north-east")
    content("y.end", $y$, anchor: "west", padding: 0.1)
    content("z.end", $z$, anchor: "south", padding: 0.2)

    set-style(mark: (end: "stealth"))
    line((z: 2.75), (z: 3.5), name: "equinox")
    content("equinox.end", $gamma$, anchor: "north-east")

    line((y: 2.75), (y: 3.5), name: "north")
    content("north.end", [N], anchor: "south", padding: 0.2)



  }),
  caption: [Demonstration of the geocentric reference frame]
)

== General Model

The model used is a numerical integrator that calculates the acceleration of a satellite in orbit. The model is based on the two-body problem, with perturbations added on. The perturbations considered are #a[SRP], atmospheric drag, solar and lunar gravity, and the $J_2$ zonal harmonic. All calculations within the model are done on the body's state vector $arrow(y)=[r_x,r_y,r_z,v_x,v_y,v_z]^T$, and converted into osculating orbital elements for analysis. Many of the algorithms used in the model are based on the algorithms provided by Curtis @Curtis2013OrbitalStudents, and the algorithm for calculating the position of the Sun is based on the algorithms provided by Meeus @Meeus1991Astronomical1991.

At each time step, the acceleration caused by the Earth's gravity and all the listed perturbations are calculated. The augmented state vector $arrow(y) prime = [v_x, v_y, v_z, a_x, a_y, a_z]^T$ is integrated in MATLAB using the `ode113` solver, where $arrow(v)$ is taken from the state vector at the start of the time step.

The perturbation acceleration, $arrow(p)$, is calculated as the sum of all perturbations, as shown in 
$ arrow(p) = arrow(p)_gamma+arrow(p)_sun+arrow(p)_moon+arrow(p)_J_2+arrow(p)_rho $
where $arrow(p)_gamma$ is the acceleration due to #a[SRP], $arrow(p)_sun$ is the acceleration due to solar gravity, $arrow(p)_moon$ is the acceleration due to lunar gravity, $arrow(p)_J_2$ is the acceleration due to the $J_2$ zonal harmonic, and $arrow(p)_rho$ is the acceleration due to atmospheric drag.

The initial conditions can be given to the model as a state vector or as an osculating orbital elements: specific angular momentum, $h$, eccentricity, $e$, inclination, $i$, #l[RAAN], $Omega$, argument of periapsis, $omega$, and true anomaly, $theta$. The model then converts these into the state vector for integration. 

The source code for the model can be found in @sourcecode.

== Perturbation Modelling

For each perturbation, the acceleration is calculated, then added on to the two-body acceleration.

=== Solar Radiation Pressure <pressure>

The algorithm for calculating the position of the Sun is given by Meeus @Meeus1991Astronomical1991. First, the mean longitude of the Sun is shown in @meanlong, and the mean anomaly is shown in @meananom, where $T$ is the number of Julian centuries since J2000.0. 

$ L_sun &= 280.459 + 36000.76983T + 0.0003032T^2 $ <meanlong>
$ M_sun &= 357.529 + 35999.0503T - 0.0001559T^2 - 0.00000048T^3 $ <meananom>

Next, the eccentricity of the Earth's orbit is given in @eccearth. $ e_earth &= 0.016708617 - 0.000042037T - 0.0000001236T^2 $ <eccearth>

The Sun's equation of centre is shown in @eoc. $ C &= (1.914602 - 0.004817T - 0.000014T^2)sin(M_dot.circle) \ & + (0.019993 - 0.000101T)sin(2M_dot.circle) \ & + 0.000289sin(3M_dot.circle) $ <eoc>

Then, the true longitude $nu_sun$ and true anomaly $theta_sun$ are calculated in @truelong and @trueanom respectively.
$ nu_sun &= L_sun + C $ <truelong>
$ theta_sun &= M_sun + C $ <trueanom>

The distance between the Sun and Earth (in astronomical units) is then calculated in @dist.
$ R_sun = 1.000001018(1-e_earth^2)/(1+e_earth cos theta_sun) $ <dist>

The obliquity of the ecliptic is calculated in @obliquity.
$ epsilon.alt &= 29.4022 - (46.8150T - 0.00059T^2 + 0.001813T^3)/3600 $ <obliquity>

The position of the Sun is finally calculated in @sunpos.
$ arrow(r)_sun = R_sun vec(cos(nu_sun) \ sin(nu_sun)cos(epsilon.alt) \ sin(nu_sun)sin(epsilon.alt))  $ <sunpos>

The unit vector pointing towards the Sun is then compared with the satellite's position vector to calculate whether the satellite is in the Earth's shadow.
To determine whether a satellite is in shadow, the procedure shown in @shadow and @noshadow is followed. 

#figure(
  cetz.canvas({
    import cetz.draw: *
    set-style(fill: green)
    circle((0,0), radius: calc.sqrt(2), name: "earth")
    set-style(fill: yellow)
    circle((-8,0), radius: 0.2, name: "sun")

    set-style(fill: black)
    circle((2,-1), radius: 0.05, name: "b")
    circle((-0.3,1.4), radius: 0, name: "suntan")
    circle((-0.3,-1.4), radius: 0.05, name: "suntan2")

    set-style(stroke: none, fill: luma(80%, 60%))
    line("suntan.center", "suntan2.center", (6,-2.5), (6,2.5), "suntan.center")
    set-style(stroke: black)

    
    set-style(fill: none)
    arc((-1,0), start: 180deg, stop: 257deg, radius: 1)
    arc((0.14,-0.8), start: 280deg, stop: 333deg, radius: calc.sqrt(calc.pow(0.14,2) + calc.pow(0.8,2)))
    arc((-1.8, 0), start: 180deg, stop: 333deg, radius: 1.8)


    circle((0.2,-1.4), radius: 0.05, name: "btan")

    line("earth.center", "b.center")
    line("earth.center", "btan.center")
    line("earth.center", "suntan2.center")

    line("sun.center", "earth.center")
    line("b.center", "btan.center")
    line("sun.center", "suntan2.center")

    content("sun.south", [Sun], anchor: "north", padding: 0.2)
    content("earth.center", [Earth], anchor: "south-west", padding: 0.1)

    content("b.east", $a$, anchor: "west", padding: 0.2)

    content((0.35, -0.4), $chi_a$)
    content((-0.6,-0.25), $chi_sun$)
    content((-1,-1.8), $chi_(a sun)$)
    
    content((-7.5,2), [Not to scale],)
  }),
  caption: [$chi_(a sun) > chi_a + chi_sun therefore a$ is in shadow]
) <shadow>

#figure(
  cetz.canvas({
    import cetz.draw: *
    set-style(fill: green)
    circle((0,0), radius: calc.sqrt(2), name: "earth")
    set-style(fill: yellow)
    circle((-8,0), radius: 0.2, name: "sun")

    set-style(fill: black)
    circle((1,3), radius: 0.05, name: "a")
    circle((-0.3,1.4), radius: 0.05, name: "suntan")
    circle((-0.3,-1.4), radius: 0, name: "suntan2")
    circle((-1,1), radius: 0.05, name: "atan")

    set-style(stroke: none, fill: luma(80%, 60%))
    line("suntan.center", "suntan2.center", (6,-2.5), (6,2.5), "suntan.center")
    set-style(fill: none, stroke: black)
    arc((-1,0), start: 180deg, stop: 103deg, radius: 1)
    arc((-0.5, 0.5), start: 135deg, stop: 72deg, radius: calc.sqrt(calc.pow(0.5,2) + calc.pow(0.5,2)))
    arc((-2, 0), start: 180deg, stop: 72deg, radius: 2)
   
    line("earth.center", "a.center")
    line("earth.center", "atan.center")
    line("earth.center", "suntan.center")

    line("sun.center", "earth.center")
    line("a.center", "atan.center")
    line("sun.center", "suntan.center")

    content("sun.south", [Sun], anchor: "north", padding: 0.2)
    content("earth.center", [Earth], anchor: "north-west", padding: 0.1)

    content("a.east", $b$, anchor: "west", padding: 0.2)

    content((0.6,0.6), $chi_b$)
    content((-0.6,0.25), $chi_sun$)
    content((-1.5,2), $chi_(b sun)$)

    content((-7.5,-2), [Not to scale])
  }),
  caption: [$chi_(b sun) < chi_b + chi_sun therefore b$ is not in shadow]
) <noshadow>

In @shadow, $chi_a$ is the angular radius of Earth from the perspective of body $a$, and the angle $chi_(a b)$ is the angle between $a$ and $b$ from the centre of Earth. The angle $chi_(a sun)$ is larger than the sum of the angles $chi_a$ and $chi_sun$, therefore it is in shadow. In contrast, the angle $chi_(b sun)$ is smaller than the sum of the angles $chi_b$ and $chi_sun$, therefore it is not in shadow. 

The angle $chi_n$ is found in @angularsize, and $chi_(n sun)$ is found in @anglebetween.

$ chi_n = arcsin(R_earth/norm(arrow(r)_n)) $ <angularsize>
$ chi_(n sun) = arccos((arrow(r)_sun dot arrow(r)_n)/(norm(arrow(r)_sun) norm(arrow(r)_n))) $ <anglebetween>

This model assumes that the sun is a point-source, the atmosphere of the Earth is thin, and that the moon never blocks the light from the Sun. Models which account for the disc of the Sun and Moon are available, but the penumbral and antumbral effects are insignificant, therefore are not considered in this model.

The force due to #a[SRP] is defined in @solar for a solar sail @Heaton2015AnModel. Since the angle of the sail, $alpha$, is assumed to be either #num[0] or #num[90]#math.degree, the force will either be the pure normal component, or #num[0], due to the sine and cosine terms. This is shown in @condition.

$ F_gamma = cases((F_gamma)_n "if" alpha = 0 \ 0 "if" alpha=90degree) $ <condition>

=== Solar Gravity

Since the position of the Sun $r_sun$ is known, the acceleration due to solar gravity can be calculated in @solargravity, where $mu_sun$ can be considered to be $G m_sun$ since $m_sun >> m_s$. The value $arrow(r)_(sun\/s)$ is the relative position vector of the satellite to the Sun.

$ arrow(p)_sun = mu_sun (arrow(r)_(sun\/s)/norm(arrow(r)_(sun\/s))^3-arrow(r)_sun/norm(arrow(r)_sun)^3) $ <solargravity>

It is clear that the two terms in the brackets are nearly equal, since the distance from the satellite to the Earth is insignificant compared to the distance to the Sun. @solargravity can be rewritten to the form shown in @tag1, where $q= arrow(r) dot (2 arrow(r)_sun - arrow(r))\/norm(arrow(r)_sun)^2 $  is a scalar variable for stability correction, and $f(q) = q(q^2-3q+3)\/(1+(1-q)^(3/2)) $ is a function used to avoid subtractive cancellation in order to avoid computing the difference between nearly equal numbers.
$ arrow(p)_sun = mu_sun / norm(arrow(r)_(sun\/s))^3 [f(q)arrow(r)_sun - arrow(r)] $ <tag1> 
The resulting $arrow(p)_sun$ is then added to the total acceleration before integration.

=== Lunar Gravity

Once again, the position of the moon must be defined in geocentric coordinates. The position of the moon is calculated using a series of coefficients defined in the Astronomical Almanac @2013The2012. The position of the moon in geocentric coordinates is defined in @moonpos where, $norm(r_moon)$ is calculated from its horizontal parallax, as seen in @hp.

$ arrow(r)_moon &= norm(arrow(r)_moon) (cos(delta)cos(lambda))arrow(i)\ &+ (cos(epsilon.alt)cos(delta)sin(lambda)-sin(epsilon.alt)sin(delta)) arrow(j)\ &+ (sin(epsilon.alt)cos(delta)sin(lambda)cos(epsilon.alt)sin(delta)) arrow(k) $ <moonpos>
$ norm(r_moon) = R_E/(sin H) $ <hp>

$lambda$, $delta$, and $H$ are defined in the Astronomical Almanac as shown in @lambda, @delta, and @hp2 respectively.
$ lambda = b_0+c_0 T_0 + sum_(i=1)^6 a_i sin(b_i +c_i T_0) $ <lambda>
$ delta = d_0 + sum_(i=1)^4 d_i sin(e_i+f_i T_0) $ <delta>
$ H = g_0 + sum_(i=1)^4 g_i cos(h_1 + k_i T) $ <hp2>

The coefficients are given in @mooncoef.

#figure(
  table(columns: 10, 
  [],table.cell(colspan: 3, [Longitude, $lambda$]), table.cell(colspan: 3, [Latitude, $delta$]), table.cell(colspan: 3, [Horizontal Parallax, $"HP"$]),
  $i$, $a_i$, $b_i$, $c_i$, $d_i$, $e_i$, $f_i$, $g_i$, $h_i$, $k_i$,
  [0],[-],[218.32],[481,267],[-],[-],[-],[-],[-],[-],
  [1],[6.29],[135.0],[477,198],[5.13],[93.3],[483,202],[0.0518],[135.0],[477,198],
  [2],[1.27],[259.3],[413,335],[0.28],[220.2],[960,400],[0.0095],[259.3],[413,335],
[3],[0.66],[235.7],[890,534],[0.28],[318.3],[6003.15],[0.0078],[253.7],[890,534],
[4],[0.21],[269.9],[954,397],[0.17],[217.6],[407,332],[0.0028],[269.9],[954,398],
[5], [0.19],[357.5],[35,999], [-],[-],[-],[-],[-],[-],
[6], [0.11],[186.5],[966,404], [-],[-],[-],[-],[-],[-],
  ), caption: [Coefficients for the calculation of the position of the moon]
) <mooncoef>

=== Atmospheric Drag

The atmospheric model used is the US Standard Atmosphere 1970 @Curtis2013OrbitalStudents, where the density, $rho_i$, is defined at 26 points throughout the atmosphere from #qty[100][km] to #qty[1000][km], and can be interpolated with the exponential equation in @density. $ rho(z) = rho_i e^(-(z-z_i)\/H_i) $ <density>
where $rho$ is the local atmospheric density, $z$ is the altitude $z_i <= z < z_(i+1)$ and $H$ is a scale height, defined as $H_i = -(z_(i+1)-z_i)\/ln(rho_(i+1)\/rho_i)$ @Curtis2013OrbitalStudents. 

The atmosphere is assumed to rotate at the same rate as the Earth, so the atmospheric velocity is the cross product of the Earth's angular velocity, $arrow(omega)_earth$, and the satellite's position vector, as shown in @relvel. $ arrow(v)_"atm" = arrow(r) times arrow(omega)_earth $ <relvel>
The relative velocity of the satellite to the atmosphere, $arrow(v)_(s\/"atm")$ is then defined in @vrel. $ arrow(v)_(s\/"atm") = arrow(v) - arrow(v)_"atm" $ <vrel>

The force due to drag is then calculated in @dragforce, where $C_D$ is the drag coefficient, $A_c$ is the cross-sectional area of the satellite, and $rho$ is the local density of the atmosphere at the satellite's altitude. $ arrow(F)_d = - arrow(v)_(s\/"atm")/norm(arrow(v)_(s\/"atm")) 1/2 C_D A_s rho norm(arrow(v)_(s\/"atm"))^2 $ <dragforce>

The acceleration due to drag is then shown in @dragacc, and added to the perturbation vector $arrow(p)$. $ arrow(p)_d = arrow(F)_d/m_s $ <dragacc>

Finally, the angle of attack of the satellite with respect to the atmosphere is calculated by finding the angle between the unit vector facing the sun and the satellite's velocity vector, then multiplying the sine of this angle by the area of the sail to obtain the cross-sectional area.   

=== $J_2$ Zonal Harmonic

A spherical coordinate system is appropriate for modelling the $J_2$ perturbation, since the effect is dependent on the latitude and distance of the satellite alone. The coordinate system is defined such that the latitude $phi.alt$ is the angle between the satellite and the equatorial plane, and $arrow(r)$ is the position of the satellite.

In this system, the rotationally symmetric perturbation is given by @J2 @Curtis2013OrbitalStudents. 

$ Phi(r, phi.alt) = mu/r sum_(k=2)^infinity J_k (R/r)^k P_k cos(phi.alt) $ <J2>

The Legendre polynomials can be generated using Rodrigues' formula, given in @rodrigues @RodriguesFamily.
$ P_n (x) = 1/(2^n n!) dif^n/(dif x^n)(x^2-1) $ <rodrigues>

Only the $J_2$ harmonic is considered in this paper, since the zonal harmonics $J_3$ and higher are three orders of magnitude smaller, and can be considered negligible @Curtis2013OrbitalStudents.
As a result, @J2 simplifies to @J2simp. $ Phi(r, phi.alt) = J_2/2 mu/norm(arrow(r)) (R_earth/norm(arrow(r)))^2 (3 cos^2 phi.alt -1) $ <J2simp>

The acceleration due to this perturbation is then the negative of the gradient of $Phi$, which, after exhaustive simplification and transformation into the Cartesian coordinate system, results in @j2final.
$ arrow(p)_J_2 = 3/2 (J_2 mu R_earth^2)/norm(arrow(r))^4 [r_x/norm(arrow(r)) (5 r_z^2/norm(arrow(r))^2 -1) arrow(i) &+ r_y/norm(arrow(r)) (5 r_z^2/norm(arrow(r))^2-1)arrow(j) \ &+ r_z/norm(arrow(r)) (5 r_z^2/norm(arrow(r))^2-3)arrow(k)] $ <j2final>

$arrow(p)_J_2$ is then added to the perturbation vector $arrow(p)$ before integration.

== Sailing Strategies

For initial simulations, the satellite was assumed to always face the Sun with a maximised area. In order to achieve this, the sail to be attached should be designed in a way such that the system is stable in attitude.

There are two main strategies for sailing in earth orbit with active control - both involve rotating the sail into a high-pressure and low-pressure configuration at different times. Firstly, a sail could be placed into a high-pressure configuration when heading towards the Sun, and a low-presure configuration otherwise - this would involve two attitude changes per orbit. An alternative strategy would involve two attitude changes per year - using a low-pressure configuration when the orbital eccentricity is decreasing, and a high-pressure configuration when the eccentricity is increasing @colombo2019modulating. Formally, in the second "modulating" approach, the area is defined in @agamma, where $A_gamma$ is the area of the satellite facing the Sun and $dot(e)$ is the instantaneous rate of change of eccentricity. 

$ A_gamma eq.delta cases(A_s "if" dot(e)>=0, 0 "if" dot(e)<0) $ <agamma>

In the model, the transition between the two configurations is instantaneous.

== Initial Conditions <ICs>

#add("TLE", "Three Line Element")

The first simulations were conducted using #a[TLE] data gathered from Celestrak @celestrek. The osculating orbital elements at epoch were extracted from the #a[TLE], and used to find the initial state vector. The initial satellites chosen were GALILEO-12 and Starlink-1132, selected for their very different orbits. The #pla[TLE] used for simulation are shown below. 

#show figure.where(kind: "tle"): set figure(supplement: "TLE")

#figure(```
STARLINK-1132           
1 45044C 20006A   25102.47965278  .00015806  00000+0  10589-2 0  1023
2 45044  53.0535 313.4777 0001340  87.0413  76.1245 15.06388359    17
```, caption: [Data for Starlink-1132 at epoch 12/04/2025], kind: "tle") <starlink>

#figure(```
GSAT0209 (GALILEO 12)   
1 41174U 15079A   25101.89955874  .00000055  00000+0  00000+0 0  9991
2 41174  55.5728 113.1030 0005451 315.2808  44.7199  1.70474505 58002
```,caption: [Data for GSAT0209 at epoch 11/04/2025], kind: "tle") <galileo>

The data extracted from these #pla[TLE] are the epoch time, inclination, #a[RAAN], eccentricity, argument of periapsis, mean anomaly, and mean motion. The epoch time is converted to Julian date, and the mean motion is converted to the semi-major axis using @meanmotion2sma @meanmotion. 

$ a = root(3, mu/n^2) $ <meanmotion2sma>

The mean anomaly is then converted to true anomaly by numerically solving Kepler's equation, shown in @mean2ecc, then substituted into @ecc2true @Curtis2013OrbitalStudents.

$ M = E - e sin E $ <mean2ecc>
$ theta = 2 arctan ( sqrt( (1+e)/(1-e)) tan E/2 ) $ <ecc2true>

The solar sails were first inputted using a spar length, such that $A_s=2b^2$. This calculated area was paired with the approximate mass of the satellite studied. 

//Simulations were conducted based on TLE data gathered from Celestrak. 

//Each simulation has different initial conditions, model is identical.

Subsequent simulations were conducted using a set of inclinations and #pla[SMA] to study a full range of orbits. The inclinations were between #qty[0][#math.degree] and #qty[90][#math.degree], and the #pla[SMA] were between #qty[7000][km] and #qty[50000][km]. A fixed area-to-mass ratio was also used, ranging between #num[1e-2] and #num[100].

== Validation

=== Solar Radiation Pressure

Validation of the solar radiation pressure model was in multiple steps - first, by validating that the calculation of the position of the Sun was correct. This was done by plotting the location the Sun in a geocentric reference frame to verify that one orbit was completed per year. Next, the position of the Sun was calculated at a given date and time. This calculation was correct within #qty[500][km], which is negligible compared to the distance to the Sun.

Next, a three year simulation was conducted considering only solar radiation pressure, compared to a simulation conducted by Curtis @Curtis2013OrbitalStudents. The initial conditions are given in @ICs12.9.

#figure(
  table(
    columns: 2,
    table.header([*Condition*],[*Iniital Value*]),
    $h$, qty[63383.4][km^2/s],
    $e$, num[0.025422],
    $Omega$, qty[45.3812][#math.degree],
    $i$, qty[88.3924][#math.degree],
    $omega$, qty[227.493][#math.degree],
    $theta$, qty[343.427][#math.degree],
    $t$, [#num[2438400.5] (Julian Date)],
    $A\/m$, qty[2][m^2/kg],
    $rho$, num[2],
  ), caption: [Initial Conditions in Example 12.9 from Curtis]
) <ICs12.9>

The results from the simulation were compared to the results from Curtis, as shown in @myresults and @curtisresults.

#figure(image("image.png", width: 80%), caption: [#a[SRP] Results from the Model]) <myresults>
#figure(image("image-1.png", width: 80%), caption: [#a[SRP] Results from Curtis]) <curtisresults>

The variation in eccentricity in both figures are approximately equal in magnitudem, but different in shape. The model results in @myresults show a net increase in $a$ and $Omega$, while Curtis' results show a net decrease. 

The normal force on the sail is given by @solar. Inputting values from IKAROS @Tsuda2013AchievementMission, the normal force is calculated to be #qty[4.33e-4][N], a factor of 2.5 off the measured thrust. This difference could be from the different sail material, as well as a different thickness. Alternatively, this difference in thrust could be based on the distance to the Sun, as this measurement was taken 3 weeks after launch @Tsuda2013AchievementMission.

=== $J_2$

The model was validated by comparing the results to the analytical solution of the $J_2$ perturbation in an example given by Curtis @Curtis2013OrbitalStudents. The initial conditions are given as the state vector $y_0 = [-3670, -3870, 4400, 4.7, -7.4, 1]^T$. Analytical calculations showed that over 4 days, $Omega_"4 days"$ changed to #qty[122.70][#math.degree], and $omega_"4 days"$ changed to #qty[52.090][#math.degree]. Results from the model considering the $J_2$ perturbation only showed $Omega_"4 days"$ was #qty[122.78][#math.degree], and $omega_"4 days"$ changed to #qty[52.016][#math.degree] - a discrepancy of 0.057% and 0.130% respectively.

== Assumptions <ass>

To summarise, the simplifying assumptions used in the model are as follows. 

For the calculation of radiation, the Sun is assumed to be a point-source of radiation, with a uniform radiation output over time - this implies that the Earth's shadow is an expanding cone, rather than a converging one. For the purposes of radiation, the atmosphere is assumed to be thin. A satellite with no sail is assumed to have an area-to-mass ratio of 0. Additionally, the difference in solar radiation pressure is assumed uniform at all points in orbits with #pla[SMA] up to #qty[50000][km]. The sail is assumed to be a flat plate, the sail material is assumed not to be degraded by exposure to #a[AO] or radiation, and the optical constants are assumed to be unaffected by temperature. In the cases where active control is studied, the spacecraft is assumed to change its attitude instantaneously.

The atmospheric model assumes that the atmosphere rotates at the same angular velocity as the Earth below it around the same axis, and that density does not vary with latitude or time. The simulations are terminated when the perigee altitude is reduced to less than #qty[100][km], since the atmospheric model is invalid below this.  

The Earth is assumed to have one harmonic - the $J_2$ zonal harmonic. Other zonal harmonics, as well as the tesseral and sectorial harmonics, are assumed to be negligible. The Moon is assumed to be a point mass unable to cast a shadow. 

The effects of other planetary bodies on the satellite are considered negligible, and the model assumes that any attitude changes the satellite makes are both instantaneous and have no immediate effect on the orbit (for example, an attitude control system that expels exhaust gases may change the velocity of the satellite). Finally, the sail itself is assumed to be perfectly rigid, with no dynamic response to changes in satellite attitude. The equations of motion of the modelled heavenly bodies are assumed to be accurate for the short period of time considered.