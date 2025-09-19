#import "@preview/wordometer:0.1.4": word-count, total-words
#import "@preview/hydra:0.5.1"
#import "@preview/cetz:0.2.2"
#import "@preview/cetz-plot:0.1.0"
#import "@preview/fancy-units:0.1.1": qty, unit
#import "@preview/lilaq:0.2.0" as lq
#import "@preview/muchpdf:0.1.1": muchpdf
#import "@preview/abbr:0.2.3": *

#show lq.selector(lq.legend): set table(columns: 4)

= Results

== Passively Stable Sail

In Figures 6-9, the eccentricity, inclination, #a[SMA], and perigee altitudes of the GSAT0209 (GALILEO 12) are shown. In Figures 10-13, the same plots are shown for STARLINK-1132. These simulations were conducted using the initial conditions described in the TLEs in @ICs, over a period of 2 years. These simulations control the area of the sail using the spar length.  


#let (t0, e0, i0, a0, p0) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_0.00_m.csv"))
#let (t1, e1, i1, a1, p1) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_10.00_m.csv"))
#let (t2, e2, i2, a2, p2) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_20.00_m.csv"))
#let (t3, e3, i3, a3, p3) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_30.00_m.csv"))
#let (t4, e4, i4, a4, p4) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_40.00_m.csv"))
#let (t5, e5, i5, a5, p5) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_50.00_m.csv"))
#let (t6, e6, i6, a6, p6) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_60.00_m.csv"))
#let (t7, e7, i7, a7, p7) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_70.00_m.csv"))
#let (t8, e8, i8, a8, p8) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_80.00_m.csv"))
#let (t9, e9, i9, a9, p9) = lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_90.00_m.csv"))
#let (t10, e10, i10, a10, p10)= lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_100.00_m.csv"))
#let (t11, e11, i11, a11, p11)= lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_110.00_m.csv"))
#let (t12, e12, i12, a12, p12)= lq.load-txt(read("../../Technical Report/data/GSAT0209 (GALILEO 12)_orbital_elements_boom_120.00_m.csv"))

#figure({
  // show: element-plot

  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Eccentricity],
    lq.plot(t0, e0, label: "0 m", mark: none,),
    lq.plot(t1, e1, label: "10 m", mark: none,),
    lq.plot(t2, e2, label: "20 m", mark: none,),
    lq.plot(t3, e3, label: "30 m", mark: none,),
    lq.plot(t4, e4, label: "40 m", mark: none,),
    lq.plot(t5, e5, label: "50 m", mark: none,),
    lq.plot(t6, e6, label: "60 m", mark: none,),
    lq.plot(t7, e7, label: "70 m", mark: none,),
    lq.plot(t8, e8, label: "80 m", mark: none,),
    lq.plot(t9, e9, label: "90 m", mark: none,),
    lq.plot(t10, e10, label: "100 m", mark: none,),
    lq.plot(t11, e11, label: "110 m", mark: none,),
    lq.plot(t12, e12, label: "120 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Eccentricity of GSAT0209 (GALILEO 12) with different boom lengths]
) <ecc>

#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Inclination (#math.degree)],
    lq.plot(t0, i0, label: "0 m", mark: none,),
    lq.plot(t1, i1, label: "10 m", mark: none,),
    lq.plot(t2, i2, label: "20 m", mark: none,),
    lq.plot(t3, i3, label: "30 m", mark: none,),
    lq.plot(t4, i4, label: "40 m", mark: none,),
    lq.plot(t5, i5, label: "50 m", mark: none,),
    lq.plot(t6, i6, label: "60 m", mark: none,),
    lq.plot(t7, i7, label: "70 m", mark: none,),
    lq.plot(t8, i8, label: "80 m", mark: none,),
    lq.plot(t9, i9, label: "90 m", mark: none,),
    lq.plot(t10,i10, label: "100 m", mark: none,),
    lq.plot(t11,i11, label: "110 m", mark: none,),
    lq.plot(t12,i12, label: "120 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Inclination of GSAT0209 (GALILEO 12) with different boom lengths]
) <inc>

#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Semi-Major Axis (km)],
    lq.plot(t0, a0, label: "0 m", mark: none,),
    lq.plot(t1, a1, label: "10 m", mark: none,),
    lq.plot(t2, a2, label: "20 m", mark: none,),
    lq.plot(t3, a3, label: "30 m", mark: none,),
    lq.plot(t4, a4, label: "40 m", mark: none,),
    lq.plot(t5, a5, label: "50 m", mark: none,),
    lq.plot(t6, a6, label: "60 m", mark: none,),
    lq.plot(t7, a7, label: "70 m", mark: none,),
    lq.plot(t8, a8, label: "80 m", mark: none,),
    lq.plot(t9, a9, label: "90 m", mark: none,),
    lq.plot(t10,a10, label: "100 m", mark: none,),
    lq.plot(t11,a11, label: "110 m", mark: none,),
    lq.plot(t12,a12, label: "120 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Semi-Major Axis of GSAT0209 (GALILEO 12) with different boom lengths]
) <sma>
#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Periapsis (km)],
    lq.plot(t0, p0, label: "0 m", mark: none),
    lq.plot(t1, p1, label: "10 m", mark: none),
    lq.plot(t2, p2, label: "20 m", mark: none),
    lq.plot(t3, p3, label: "30 m", mark: none),
    lq.plot(t4, p4, label: "40 m", mark: none),
    lq.plot(t5, p5, label: "50 m", mark: none),
    lq.plot(t6, p6, label: "60 m", mark: none),
    lq.plot(t7, p7, label: "70 m", mark: none),
    lq.plot(t8, p8, label: "80 m", mark: none),
    lq.plot(t9, p9, label: "90 m", mark: none),
    lq.plot(t10,p10,label: "100 m", mark: none),
    lq.plot(t11,p11,label: "110 m", mark: none),
    lq.plot(t12,p12,label: "120 m", mark: none),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Periapsis of GSAT0209 (GALILEO 12) with different boom lengths]
) <per>

// Update the Starlink data plots with the same changes
#let (t0, e0, i0, a0, p0) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_0.00_m.csv"))
#let (t1, e1, i1, a1, p1) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_5.00_m.csv"))
#let (t2, e2, i2, a2, p2) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_10.00_m.csv"))
#let (t3, e3, i3, a3, p3) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_15.00_m.csv"))
#let (t4, e4, i4, a4, p4) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_20.00_m.csv"))
#let (t5, e5, i5, a5, p5) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_25.00_m.csv"))
#let (t6, e6, i6, a6, p6) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_30.00_m.csv"))
#let (t7, e7, i7, a7, p7) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_35.00_m.csv"))
#let (t8, e8, i8, a8, p8) = lq.load-txt(read("../../Technical Report/data/STARLINK-1132_orbital_elements_boom_40.00_m.csv"))

// #let element-plot = it => {
//   show: lq.set-diagram(
//     cycle: (
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(10%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(20%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(30%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(40%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(50%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(60%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(70%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(80%)); it},
//       it => {set lq.style(fill: gradient.linear(..color.map.icefire).sample(90%)); it},
//     ),
//   )
//   it
// }
 
#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Eccentricity],
    lq.plot(t0, e0, label: "0 m", mark: none,),
    lq.plot(t1, e1, label: "5 m", mark: none,),
    lq.plot(t2, e2, label: "10 m", mark: none,),
    lq.plot(t3, e3, label: "15 m", mark: none,),
    lq.plot(t4, e4, label: "20 m", mark: none,),
    lq.plot(t5, e5, label: "25 m", mark: none,),
    lq.plot(t6, e6, label: "30 m", mark: none,),
    lq.plot(t7, e7, label: "35 m", mark: none,),
    lq.plot(t8, e8, label: "40 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Eccentricity of STARLINK-1132 with different boom lengths],
) <ecc2>

#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Inclination (#math.degree)],
    lq.plot(t0, i0, label: "0 m", mark: none,),
    lq.plot(t1, i1, label: "5 m", mark: none,),
    lq.plot(t2, i2, label: "10 m", mark: none,),
    lq.plot(t3, i3, label: "15 m", mark: none,),
    lq.plot(t4, i4, label: "20 m", mark: none,),
    lq.plot(t5, i5, label: "25 m", mark: none,),
    lq.plot(t6, i6, label: "30 m", mark: none,),
    lq.plot(t7, i7, label: "35 m", mark: none,),
    lq.plot(t8, i8, label: "40 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Inclination of STARLINK-1132 with different boom lengths]
) <inc2>

#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Semi-Major Axis (km)],
    lq.plot(t0, a0, label: "0 m", mark: none,),
    lq.plot(t1, a1, label: "5 m", mark: none,),
    lq.plot(t2, a2, label: "10 m", mark: none,),
    lq.plot(t3, a3, label: "15 m", mark: none,),
    lq.plot(t4, a4, label: "20 m", mark: none,),
    lq.plot(t5, a5, label: "25 m", mark: none,),
    lq.plot(t6, a6, label: "30 m", mark: none,),
    lq.plot(t7, a7, label: "35 m", mark: none,),
    lq.plot(t8, a8, label: "40 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Semi-Major Axis of STARLINK-1132 with different boom lengths]
) <sma2>
#figure({
  // show: element-plot
  lq.diagram(
    width: 8cm,
    height: 3cm,
    xlabel: [Time (years)],
    ylabel: [Periapsis (km)],
    lq.plot(t0, p0, label: "0 m", mark: none,),
    lq.plot(t1, p1, label: "5 m", mark: none,),
    lq.plot(t2, p2, label: "10 m", mark: none,),
    lq.plot(t3, p3, label: "15 m", mark: none,),
    lq.plot(t4, p4, label: "20 m", mark: none,),
    lq.plot(t5, p5, label: "25 m", mark: none,),
    lq.plot(t6, p6, label: "30 m", mark: none,),
    lq.plot(t7, p7, label: "35 m", mark: none,),
    lq.plot(t8, p8, label: "40 m", mark: none,),
    legend: (position: (100% + .5em, 0%)),
  )}, caption: [Periapsis of STARLINK-1132 with different boom lengths]
) <per2>


== Active Control <strat1>

This section details the results from the first active control strategy, where the sail is rotated to face the Sun when it is travelling away, and rotated 90#math.degree to the Sun when travelling towards. @e-time-1 shows the variation in eccentricity with differeing area-to-mass ratios for an initial #a[SMA] of $a_0=#qty[7000][km]$ and initial inclination of $i_0=#qty[0][#math.degree]$. @e-time-inc shows the variation in eccentricity with a constant area-to-mass ratio, for an initial #a[SMA] of $a_0=#qty[11300][km]$ and varying inclination from $i_0=0$ to $i_0=#qty[90][#math.degree]$. Finally, @e-time-sma shows the variation in eccentricity with a constant area-to-mass ratio, for an initial inclination of $a_0=#qty[0][#math.degree]$ and varying #a[SMA] from $a_0=#qty[7000][km]$ to $a_0=#qty[50000][km]$. All simulations have an initial #s[RAAN] of $Omega_0=0$.

#let data1 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e-02.csv"), skip-rows: 1)
#let data2 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e-01.csv"), skip-rows: 1)
#let data3 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e+00.csv"), skip-rows: 1)
#let data4 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e+01.csv"), skip-rows: 1)
#let data5 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e+02.csv"), skip-rows: 1)

#figure(
  lq.diagram(
    width: 8cm, height: 3cm,
    yscale: "log",
    lq.plot(
      data1.at(0), data1.at(2), label: "0.01", mark: none,
    ),
    lq.plot(
      data2.at(0), data2.at(2), label: "0.1", mark: none,
    ),
    lq.plot(
      data3.at(0), data3.at(2), label: "1", mark: none,
    ),
    lq.plot(
      data4.at(0), data4.at(2), label: "10", mark: none,
    ),
    lq.plot(
      data5.at(0), data5.at(2), label: "100", mark: none,
    ),
    xlabel: [Time (days)],
    ylabel: [$e$],
    legend: (position: (100% + .5em, 0%))
  ),
  caption: [Eccentricity over time - constant $a_0$ and $i_0$, varying $(A\/m)_0$]
) <e-time-1>

#figure(
  lq.diagram(
    width: 8cm, height: 3cm,
    yscale: "log",
    lq.plot(
      data1.at(0), data1.at(1), label: "0.01", mark: none,
    ),
    lq.plot(
      data2.at(0), data2.at(1), label: "0.1", mark: none,
    ),
    lq.plot(
      data3.at(0), data3.at(1), label: "1", mark: none,
    ),
    lq.plot(
      data4.at(0), data4.at(1), label: "10", mark: none,
    ),
    lq.plot(
      data5.at(0), data5.at(1), label: "100", mark: none,
    ),
    xlabel: [Time (days)],
    ylabel: [$a$ (km)],
    legend: (position: (100% + .5em, 0%))
  ),
  caption: [Semi-Major Axis over time - constant $a_0$ and $i_0$, varying $(A\/m)_0$]
) <sma-time-1>

#let data1 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_0_am_1.00e+01.csv"), skip-rows: 1)
#let data2 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_10_am_1.00e+01.csv"), skip-rows: 1)
#let data3 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_20_am_1.00e+01.csv"), skip-rows: 1)
#let data4 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_30_am_1.00e+01.csv"), skip-rows: 1)
#let data5 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_40_am_1.00e+01.csv"), skip-rows: 1)
#let data6 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_50_am_1.00e+01.csv"), skip-rows: 1)
#let data7 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_60_am_1.00e+01.csv"), skip-rows: 1)
#let data8 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_70_am_1.00e+01.csv"), skip-rows: 1)
#let data9 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_80_am_1.00e+01.csv"), skip-rows: 1)
#let data10 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_90_am_1.00e+01.csv"), skip-rows: 1)

#figure(
  lq.diagram(
    width: 8cm, height: 3cm,
    yscale: "linear",
    lq.plot(
      data1.at(0), data1.at(2), label: "0°", mark: none,
    ),
    lq.plot(
      data2.at(0), data2.at(2), label: "10°", mark: none,
    ),
    lq.plot(
      data3.at(0), data3.at(2), label: "20°", mark: none,
    ),
    lq.plot(
      data4.at(0), data4.at(2), label: "30°", mark: none,
    ),
    lq.plot(
      data5.at(0), data5.at(2), label: "40°", mark: none,
    ),
    lq.plot(
      data6.at(0), data6.at(2), label: "50°", mark: none,
    ),
    lq.plot(
      data7.at(0), data7.at(2), label: "60°", mark: none,
    ),
    lq.plot(
      data8.at(0), data8.at(2), label: "70°", mark: none,
    ),
    lq.plot(
      data9.at(0), data9.at(2), label: "80°", mark: none,
    ),
    lq.plot(
      data10.at(0), data10.at(2), label: "90°", mark: none,
    ),
    xlabel: [Time (days)],
    ylabel: [$e$],
    legend: (position: (100% + .5em, 0%))
  ),
  caption: [Eccentricity over time - constant $a_0$=#qty[11300][km] and $(A\/m)_0$=#qty[10][m^2/kg], varying $i_0$]
) <e-time-inc>

#let data1 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_7000_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data2 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_11300_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data3 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_15600_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data4 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_19900_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data5 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_24200_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data6 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_28500_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data7 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_32800_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data8 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_37100_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data9 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_41400_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data10 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_45700_i_0_am_1.00e+02.csv"), skip-rows: 1)
#let data11 = lq.load-txt(read("../data/twiceperorbit_10year/orbit_a_50000_i_0_am_1.00e+02.csv"), skip-rows: 1)

#figure(
  lq.diagram(
    width: 7cm, height: 3cm,
    yscale: "linear",
    lq.plot(
      data1.at(0), data1.at(2), label: "7000 km", mark: none,
    ),
    lq.plot(
      data2.at(0), data2.at(2), label: "11300 km", mark: none,
    ),
    lq.plot(
      data3.at(0), data3.at(2), label: "15600 km", mark: none,
    ),
    lq.plot(
      data4.at(0), data4.at(2), label: "19900 km", mark: none,
    ),
    lq.plot(
      data5.at(0), data5.at(2), label: "24200 km", mark: none,
    ),
    lq.plot(
      data6.at(0), data6.at(2), label: "28500 km", mark: none,
    ),
    lq.plot(
      data7.at(0), data7.at(2), label: "32800 km", mark: none,
    ),
    lq.plot(
      data8.at(0), data8.at(2), label: "37100 km", mark: none,
    ),
    lq.plot(
      data9.at(0), data9.at(2), label: "41400 km", mark: none,
    ),
    lq.plot(
      data10.at(0), data10.at(2), label: "45700 km", mark: none,
    ),
    lq.plot(
      data11.at(0), data11.at(2), label: "50000 km", mark: none,
    ),

    xlabel: [Time (days)],
    ylabel: [$e$],
    legend: (position: (100% + .5em, 0%))
  ),
  caption: [Eccentricity over time - constant $(A\/m)_0$ and $i_0$, varying $a_0$]
) <e-time-sma>

@deltav-24200 shows the $Delta v$ used by the sail to deorbit the satellite from an initial #a[SMA] of #qty[24200][km].

#figure(table( columns: 4, table.header([*$a_0 (#unit[km])$*],[*$i_0 (#unit[#math.degree])$*],[*$A\/m (#unit[m^2/kg])$*],[*$Delta v$ (#unit[km/s])*],),
[24200],      [0],          [10],                 [10.461258],      
[24200],      [0],          [100],                 [3.592234] ,      
[24200],      [10],         [10],                 [9.800563] ,      
[24200],      [10],         [100],                 [3.619368] ,      
[24200],      [20],         [10],                 [10.824125],      
[24200],      [20],         [100],                 [3.645967] ,      
[24200],      [30],         [10],                 [13.090078],      
[24200],      [30],         [100],                 [3.386165] ,      
[24200],      [40],         [10],                 [11.947225],      
[24200],      [40],         [100],                 [3.400592] ,      
[24200],      [50],         [10],                 [13.316279],      
[24200],      [50],         [100],                 [3.412581] ,      
[24200],      [60],         [10],                 [11.973137],      
[24200],      [60],         [100],                 [3.421021] ,      
[24200],      [70],         [10],                 [11.123688],      
[24200],      [70],         [100],                 [3.426314] ,      
[24200],      [80],         [10],                 [11.230882],      
[24200],      [80],         [100],                 [3.427841] ,      
[24200],      [90],         [10],                 [11.112189],      
[24200],      [90],         [100],                 [3.427660],

), caption: [Accumulated $Delta v$ for deorbited satellites at $a_0=#qty[24200][km]$]) <deltav-24200>